    def fla_gdn_prefill(
        q: torch.Tensor,
        k: torch.Tensor,
        v: torch.Tensor,
        g: torch.Tensor,
        beta: torch.Tensor,
        initial_state: torch.Tensor,
        scale: float,
        prebuilt_meta,
        fused_fwd,
    ) -> tuple[torch.Tensor, torch.Tensor]:
        """Run the A2/A3 Phase6 FLA NPU GDN prefill kernel."""
        # l2norm is done inside the kernel (use_qk_l2norm_in_kernel=True),
        # so the external l2norm_fwd calls are removed.
        head_first_qkv = tuple(x.transpose(1, 2) for x in (q, k, v))
        if all(x.is_contiguous() for x in head_first_qkv):
            q, k, v = head_first_qkv
            layout = "BNSD"
        else:
            q, k, v = (x.contiguous() for x in (q, k, v))
            layout = "BSND"
        g = g.to(torch.float32).contiguous()
        # fused_gdn_gating already emits sigmoid(beta), so beta is forwarded
        # as-is and the kernel must not apply the sigmoid a second time.
        beta = beta.to(v.dtype).contiguous()
        initial_state = initial_state.contiguous()

        cu_seqlens = prebuilt_meta.cu_seqlens_host
        chunk_indices = prebuilt_meta.chunk_indices_chunk64_host
        keep_meta = prebuilt_meta.keep_meta
        initial_state_kern = initial_state
        if keep_meta is not None:
            cu_seqlens = prebuilt_meta.cu_seqlens_kern
            initial_state_kern = initial_state[keep_meta]

        output, final_state, *_ = fused_fwd(
            q,
            k,
            v,
            g,
            beta,
            initial_state=initial_state_kern,
            output_final_state=True,
            chunk_size=64,
            cu_seqlens=cu_seqlens,
            chunk_indices=chunk_indices,
            scale=scale,
            layout=layout,
            use_exp2=False,
            use_qk_l2norm_in_kernel=True,
            use_beta_sigmoid_in_kernel=False,
            allow_neg_eigval=False,
            disable_recompute=False,
            state_v_first=True,
        )
        if keep_meta is not None:
            full_final_state = initial_state.clone()
            full_final_state[keep_meta] = final_state
            final_state = full_final_state
        return output, final_state
