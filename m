Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50ED9606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 21:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N37jw3/0
Received: by kanga.kvack.org (Postfix)
	id 116316B05B0; Sat, 19 Dec 2026 16:47:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A1366B05B1; Sat, 19 Dec 2026 16:47:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EAA426B05B2; Sat, 19 Dec 2026 16:47:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B5F3D6B05B0
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 16:47:31 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1083A80DBC
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:47:31 +0000 (UTC)
X-FDA: 85562069502.24.B2C464F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 52F634000E
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:47:29 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="N37jw3/0";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797716849;
	b=mhtxgoNqLo0I/mqYPKsNTWN/TqVNkKKn8fgaN33sz8lqx+fKHbnPhdPoRpnXWVFt57MDxs
	AGFD/H6KZsVKFhkt1BWzKsLKMXCBBEHQlfJVeRHSVjwMwPOya6N/Napg6g8zSoNpZ5xma/
	bEhcMPGbURnenPxR8hczjkyG4ucdzM0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797716849;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qHZlGS7QTdZfu/wDFjAJD6Xwlt7lt5AepjimtkJjL3g=;
	b=zU9T21p/sLiveUZMvKfkNOLu9bvjNAMb7XG57j4wmUlX7JCkFy39BslfyXyC7ng9wlM+Dk
	YURoI7RDcm7g7QQzcRU1PtUDEqPcZidA5VAl2z/RrLwWhN3gEbjVV4xcaf0hqBrBufFAZk
	//beYivoybJDG5RF3QVc78gD+emcXLM=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="N37jw3/0";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E5D3660924;
	Sat, 19 Dec 2026 21:47:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8243E1F000D9;
	Sat, 19 Dec 2026 21:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797716847;
	bh=qHZlGS7QTdZfu/wDFjAJD6Xwlt7lt5AepjimtkJjL3g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N37jw3/0xYmuDhninRoTB6hREV5WqcvG1b4jPToIJqDc6MXnWULp61slU5rJaKuuq
	 xEwmhdwoUsyFZz7/RT61hHZJenyK4zEYLClva3A/JnpzVrhme4DAmxKB89a2tnMihZ
	 jwU/mB6kxbWR6OGRgvvzwCvWdVaYFEOTFvgl4/9WuhrwdgYQYlbhUishQjiku5lupy
	 YEA8Anms/v2epuxtJpPr/EgeBC76X9mPAIWXHpVWmvFClTlVHJgTMNuMpaLDkP/rkM
	 7EOO188aKIqwRygKTNhO/aSyYNN+NbsFT3Vf16ak2CXdlvXTyxAHVPg3cykudNZkVJ
	 bZjegCIk/deMA==
Message-ID: <sashiko-outbox-279841@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] drm/xe: Work around media 52-bit limitation on CRI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org, linux-mm@kvack.org, thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com, alan.previn.teres.alexis@intel.com, fei.yang@intel.com, anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com, matthew.brost@intel.com, leonro@nvidia.com, logang@deltatee.com, jgg@ziepe.ca, lukas@wunner.de, m.szyprowski@samsung.com, robin.murphy@arm.com
In-Reply-To: <20261218214701.316110-9-stuart.summers@intel.com>
References: <20261218214701.316110-6-stuart.summers@intel.com>
 <20261218214701.316110-9-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 21:47:22 +0000
X-Rspamd-Queue-Id: 52F634000E
X-Stat-Signature: 4fra3tkwz9zbbh176brni3uyzakh9hau
X-Rspam-User:
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797716849-317951
X-HE-Meta: U2FsdGVkX1+H8GNwL3SkEHJrXt/N6B/7g5lW1eMqhfO3a6felq5hUyqHw29UuTpFqnjVwPbkS3jPXktJf6CuBJjxlJsb67HrM5JokZIM7eWwMU3QRQyu1bs1A2+Rk00z2E7VGkgblWvsGvibBVV7OvOHa7mgozdy+wJ0dXgjygNV0eQ5V9vwRXQsHR/LZPKA3x/CwTCOAktg8HoJMlGttKnNcCCuSR6KWS+8Kv7B1GNBUAxofZXSvw6qTvdr83t2I26LYuzKnoFlLFXIKECJObGe6COk48sfYhLbJZBwF9rirv1SDgXDrtFm9fU/OuwA7FO0Y08jwKSp9sngqXqhZulQ6lAUdX6v36BgB63a27tDV5NhWeaozslXM3ZKZxfzXkd8r1h6cojdLesEuHac9pSXsOAQ9r5+rs5E6K71rwjervHz3A3n1YWhOmPMkftJebFqAr+l8N3+lRBq21b2cmAcdk+JhbEY12T02knN3+zwa7GXzVlxGegqBMXHEOUWGanXiTNfNCoVgKYecjzd/eoLskuQdplkc41O97LUjXcK5CYVV8gSSC++X+EPBTH9b18S+l1+fcFMHjDsUZuwSIKRmpsBKf6yxBmyn6zvC8pZvHgsrZk70YYHqKVn9M1AW+cAM6d9yWuWiPvDqHIniB/Ni39FwEWf6+zrqXnQJoBW6RrnzrcE7UU6snTThvPRcLwk93BHMufvj6uIPYIxD7GT+M1qeL4pPbmcuCLiIO6dcbJhTSBrNILZukogD34kVWxvJpQSCAiYhJqnsMtRNbZabCcMCt9MIsiojtLiLcoRNXjJ4TbQNfAjJOWVsv7j5wnbeROprWdzSmHBckwCSur81sSKxOg4Jw8l5Yx0uy4h4vMxNG1mZjrMCP12HX+PduHCpdy1P+1IKC5XJmQC3BrFVysTk/vQitoFB1wfhF3kJr6S050/ejPoGoxs8XPuLJqWeNyI1/iaIqBSitb
 gtxHgeRI
 4vH/OUpKtImTSRdw1z6Qg0q9BWDOYnOM3UQuO8V15Y4XTBmilhv+c/UK66BO92pmNlpWL6JfvgWfIXXFoic+KJqi7oJUiQUC7XaMMn+Ko8b/+CaFyaFozXf/qAL5SYC2hNW83TXtOSQz9ACM6uM3QPq+hFnFDvIzVYKBjWBTygfbOOffnQNhV19j3RLtKK+udAGpRDlfPV0Dv/XAoN9p4XFLWT6Kjn7s4g/GohZLPm0oCbqZHYjo/eN7dzZ75VW1UpiLcBjM8wVEIuihEUrmPlvuEPfDGxV+bB6GMkbofDzq/xiMGy3EdBpK1+SvL2D0Enspao+Otk0nrIdJCYPKlX/LsU4pqxP8Q6kcgtaAc8881q/IobdHJx037mh40Y0iC+TtsUy33cKLspUx4FoLa3ZDyILEFUOpzfnbB7SDGj+/R1BCTCnk/x4I9ze3rG7v+wjpUpomswz0uxkuDQSyaDqXPZmZwbGWUgorQ4r8iINLjUczFbKZ7V/+okCqrlzxZjlxh70YHWz2UlEGz98zA/XbfTe9PsS6GGEKTwOdnVPuo7jMUQ3wbcSQ7yF7FonS1wk8/eQ05jhdOVcYbtBIwG8sQGB9v05d4ho2/JxuwnThHjbwoDfwxpWpqm5j1IraIISbt50HfosNMAg4jDTFJFCiYMSoqlrHjSAw7EkxCX+akNhw3E/nEmDdBJQyFyQWv0gxPmTpqE5sOCjfV9Moa/JkaqhqPIBeDUOUQhX/iYPz1Ec5mSYEB41uAY6TZFbeybTkZHhpSUgPvyUU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe: read_gmdid() VF media fallback runs noisy GuC
  bootstrap retries
- [Low] drm/xe: commit message omits -EREMOTEIO dma-buf rejection
- [Low] drm/xe: cri_media_addressable() calls internal use_dma_iommu()
  API
--

commit a4f655aa789c979e526e6e38c7658dea95268068
Author: Stuart Summers <stuart.summers@intel.com>

> drm/xe: Work around media 52-bit limitation on CRI
>
> CRI media only supports 46-bit GPA. With the IOMMU handing out IOVAs
> above 46 bits this shows up as ATS translation errors and a media
> GuC load failure.
>
> The workaround for this is broken into a couple of parts:
> 1) Media is now disabled by default on CRI. It can be enabled by
>    listing it in the gt_types_allowed configfs attribute.
> 2) When media is enabled, implement certain workarounds to
>    ensure compute performance remains optimal and media accesses
>    do not result in the above mentioned translation errors.
>
> The first part of the workaround means for the customers who are
> not interested in using media, they can retain the full 52-bit GPA
> range for a broader PCIe installation without worrying about any
> specific limitation to support the media workloads on this device.
>
> Additionally, to ensure power is not consumed by media in this
> configuration, a new interface is added between the KMD and the GFSP
> firmware to bring media down into a low power state.
>
> The second part of the workaround again is broken down into a few
> parts:
> 1) The whole device is restricted to 46-bit GPA.
> 2) Disable address translation in the media block alone to allow
>    faster translation for compute workloads with PCIe level address
>    translation enabled while ensuring host accesses beyond 46-bits
>    (e.g. coming from another 52-bit supporting device) are still
>    limited to 46-bits for the CRI media.
>
> Media needs every device DMA address to stay within 46 bits. With the
> IOMMU translating device DMA that is guaranteed by the IOVA allocator
> honoring the clamped mask. Without it, DMA addresses are host physical
> addresses, so media stays enabled only when the end of the host
> physical address space (iomem_resource.end) fits in 46 bits. This is
> the CPU physical address width rather than the extent of RAM, since
> MMIO and hot-added memory can sit above it. Host memory encryption
> (SME) adds the C-bit above that width to DMA addresses, so disable
> media in that case too.
>
> In order to disable address translation for media, a certain register
> programming which is not accessible from the host must be engaged. To
> facilitate this, an additional new interface is added between the KMD
> and the GFSP firmware to do this programming.
>
> A VF makes its own media decision but cannot see the PF's, so it may
> want media the PF has not brought up. The media GuC then never replies
> to the VF bootstrap, so treat that as media being absent and continue
> without it rather than failing probe.
>
> Wa_22023247043
>
> Fixes: 0305271b007d ("drm/xe/cri: Drop force_probe requirement")
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> Reviewed-by: Matthew Brost <matthew.brost@intel.com>
> Acked-by: Matt Roper <matthew.d.roper@intel.com>

[Severity: Low]
Should the commit message also mention the new -EREMOTEIO rejection for
imported dma-bufs?

In drivers/gpu/drm/xe/xe_bo.c, xe_bo_move_dmabuf() now calls
xe_bo_dmabuf_check_sg() and rejects imported dma-bufs with -EREMOTEIO
when any DMA segment exceeds the clamped 46-bit DMA mask while media is
allowed on CRI.  Since this is a userspace-visible behavioral change, it
should be documented in the commit log.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 1c1832f62e598..1b1c354e5bfad 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c

[ ... ]

> @@ -673,8 +677,24 @@ static int read_gmdid(struct xe_device *xe, enum xe_=
gmdid_type type, u32 *ver, u
>  		xe_guc_comm_init_early(&gt->uc.guc);
> =20
>  		err =3D xe_gt_sriov_vf_bootstrap(gt);
> -		if (err)
> +		if (err) {
> +			/*
> +			 * The PF may have disabled media independently of this
> +			 * VF's own decision, leaving no media GuC to talk to.
> +			 * That only shows up as no reply at all; any other
> +			 * error means a GuC answered and is a real failure.
> +			 */
> +			if (type =3D=3D GMDID_MEDIA &&
> +			    (err =3D=3D -ETIMEDOUT || err =3D=3D -ENOLINK)) {
> +				drm_info(&xe->drm,
> +					 "media not available from PF (%pe), continuing without media\n",
> +					 ERR_PTR(err));
> +				xe->info.media_allowed =3D false;
> +				*ver =3D *revid =3D 0;
> +				return 0;
> +			}
>  			return err;
> +		}
> =20
>  		val =3D xe_gt_sriov_vf_gmdid(gt);

[Severity: Medium]
Can treating -ETIMEDOUT and -ENOLINK from xe_gt_sriov_vf_bootstrap() as a
normal fallback cause long probe stalls and spurious fault telemetry when
the PF has disabled media?

This path is hit whenever a VF probes with media allowed while the PF has
no media GuC running (for example, default VFs on non-CRI SR-IOV
platforms when the PF disables media via configfs, or CRI when the PF
drops media via cri_media_addressable() or sysctrl_media_drop()).

xe_gt_sriov_vf_bootstrap() calls vf_reset_guc_state(), which retries
guc_action_vf_reset() up to 10 times on -ETIMEDOUT with 50 ms waits in
xe_guc_mmio_send_recv() (at least 500 ms per VF, or 662 ms when the
register reads back 0 and triggers FLR retries).  Because sriov_add_vfs()
probes VFs sequentially during pci_enable_sriov(), this stall scales
linearly with num_vfs.

Each failed attempt also calls xe_log_err(gt, GUC, ...), emitting up to
10 SIGID=3D104 (XE_SIGID_RUNTIME_FW) errors plus xe_gt_sriov_err() before
the benign drm_info() message.  On CRI VFs, vf_update_device_info() does
not clear xe->info.has_driver_cper, so each xe_log_err() also emits a
spurious CPER_SEV_RECOVERABLE record via xe_cper_emit() during a healthy
probe.

Using a quiet, single-attempt probe for optional GMDID_MEDIA detection
would avoid both the retry stall and the spurious error and CPER
telemetry.

[ ... ]

> +static bool cri_media_addressable(struct xe_device *xe)
> +{
> +	/*
> +	 * iomem_resource.end is only narrowed to the CPU physical address
> +	 * width on x86, so without the IOMMU, media is disabled elsewhere
> +	 * (e.g. arm64).
> +	 */
> +	u64 host_max_addr =3D iomem_resource.end;
> +
> +	if (use_dma_iommu(xe->drm.dev))
> +		return true;

[Severity: Low]
Should cri_media_addressable() avoid calling use_dma_iommu() from
linux/iommu-dma.h?

use_dma_iommu() is an internal DMA-mapping dispatch helper used only by
kernel/dma/, drivers/iommu/dma-iommu.c, and arch/x86/mm/mem_encrypt.c,
not a public driver API.  On platforms where an IOMMU translates DMA
through custom struct dma_map_ops rather than dma-iommu, it also returns
false and unnecessarily disables CRI media.

Could this use iommu_get_domain_for_dev() from linux/iommu.h and check
for IOMMU_DOMAIN_DMA or IOMMU_DOMAIN_DMA_FQ instead, as
amdgpu_device_is_iommu_dma() does?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218214701.3161=
10-6-stuart.summers@intel.com?part=3D3

