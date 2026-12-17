Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A61C9606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C658S24W
Received: by kanga.kvack.org (Postfix)
	id 863AC6B0675; Thu, 17 Dec 2026 16:58:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 813776B0676; Thu, 17 Dec 2026 16:58:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 72A1C6B0677; Thu, 17 Dec 2026 16:58:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4035A6B0675
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:58:59 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7C51C80433
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:58:58 +0000 (UTC)
X-FDA: 85554840756.13.BE523D4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id B5CAF1C0011
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:58:56 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C658S24W;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797544736;
	b=iE5gEc7Ym3/NUr29nfboWTMP2R3wogUJHkUvfc7ZLD3uD/Bpz6v/YQg1o+OR8G/6aePCiz
	xNk9RJsR6jEmkn4IckCXDM8SdJ0NV0XjHa2vbISfT7kqbdPOrBPJ8Mi1fz1rxRq8EW6N6s
	8CxMLyS3d99FNKkRhXfsK9IDvoxoD1Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797544736;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=73Usio91F6m5UMByWu/zRuAF8TbBifmYUtrOSsO6qjE=;
	b=6OUAQcj5ZhMmjIWyNUE0q+XYmi+CQjFEX5Xu0xW4t9W8kQIXdU9h+GRDaTcJL55tOgWM7d
	AqbEagk+eHW5lvNbVFNEQKfH448uMOqRCveZQo2al3N6wDB26xRSI2fhhBibJsUXx7klET
	DbtkqBJQ+XoLaYmWZ/fFPdapw2/EX18=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C658S24W;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D1806415E8;
	Thu, 17 Dec 2026 21:58:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A0BD1F000D9;
	Thu, 17 Dec 2026 21:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797544735;
	bh=73Usio91F6m5UMByWu/zRuAF8TbBifmYUtrOSsO6qjE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C658S24WBpw2y0eT+iVUhUU4pmfcOkRsggcYypHHD73SevyswVYt/npDbskQK9CFg
	 a9Z6TP4Pi0bajhJ4GYEqJpgAbbCER8kPSgKqvg9mQ6V23KX1QoVsTkmDJccuKn1UKb
	 jmnC93pLcNPT7XnL+gSP3hxMRPpOBgRac9mM7SeXQ50kr32TDS6dm4uCcvgE0EBkgw
	 Xh/gzY250IKsbBjeRGr9nMhlL5SXWyTb73b8ahhHC2DN4hF2CM8OEkCP8vvhYVAjEB
	 Hma1KjKEYrdCV9eVtsyZMfm3zhIqWRg75BsK05onCK9gRisOhwpUDsTJ0qNVMPj90y
	 YZAyKgU3ETadQ==
Message-ID: <sashiko-outbox-276299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] drm/xe: Work around media 52-bit limitation on CRI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org, linux-mm@kvack.org, thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com, alan.previn.teres.alexis@intel.com, fei.yang@intel.com, anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com, matthew.brost@intel.com
In-Reply-To: <20261216215837.89235-7-stuart.summers@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
 <20261216215837.89235-7-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:58:54 +0000
X-Stat-Signature: 9s76tnkq6z1zqf5o355mmhf4p981dzcc
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B5CAF1C0011
X-HE-Tag: 1797544736-362871
X-HE-Meta: U2FsdGVkX18beMcaKhV4Dsq4hLmFNio8+pdCAeGd8ZATGnHQNFwx4zVkGPSyMUymYqMTBj3+1pk5Rjqyq+GCjD/ueBfdCzJS8Wy0VpC+V8n2qaX/gFJsAQq4x3fxHnou9rZyfx4WI3vgP/Ciwoi5fLRKBRdSY8gBPN46CxACpKoW0WbKAUKOWDlvLg107ZlfJZz78mIwGBymX4Cj+MvlsiELqC8TvaqpPlQ1umbkXS0yUum6SOMauwc5I0k42nns9HzBXXJEi/zXeqBPTCg1VIsKbXADufHR2kXSCtqCpTmpBxnAmYL8aB1S+20u6HFzTQi/uqzCZtyKNRb0vTmP3eflJ2cFv9wkO2fk70LjsiYaS0S8GvLnvWgJNV+RpiY/BTB/JQwiRNxZTnDp5gPMrfn64k7iZKnkewDylOPLjCk6Iw+77wksJscrHhjkhp8wZ3KecoKkplQsXAs6Qm45WW4lfInt8Oz6PqMj/8KOpOV3ENvr1BRtWgjnNU+9fHyaYLvsZtUhM1ZW6DFu3F8s29m4y//Tnno+QILNZREfFlbix7SFsEitTA557x87+Nw423G66Nt6LRPVicCATfbm3JrAwgiEFrpQydVQA9PZce7+uKZ2+Z64KjNhG6O0CikfYhaX6IIiNqA+TgPBPsk78HUCtkQk7NMydm1d4tYiaBsDAb3KaH6nhccpzfKYYsFOAIwPu+/zrP7lWALLn2GKMKpbwz3u9r/rtknJTnM+JzthJNgqpRaAJfXf0z3hfD2DSs0KIUKrQ3grm0OJFBM/2KBtIkDRysJnhGqehUkN94EKtA97pewaxV5RbA3jYohUas0zHQSbafn8w4kJc01fh8nITvl2hY8mZ0tF+Ovo51Eryz7q37RAbCMao4GOp+Y4ikk/M+rBQlhp6ox5HXJE3LR6h0t6C/o/yPUXE5ZuFy0lSg9vy5eK+6Ks2nknhXecO6LcbOOS04ftB3cxzWy
 iAsJ+yfP
 IFFU0mAKFAJOesxghGdQ5lMcIqoH1+VtZiIRVJ6qb5bDty3/WNFMEanuutNXUxpz1WtKNL6rGBuFjTbW01dkgbyrwQ0qhAsHaPgH2LTEoSg4EZvnkzDgt2TaPStOyKoogP/E20UPtOCBoZGt1vFZi8DWZmyWqHp6Va/+qMCUUUqRZ4R3vbi++ArBZMLpEVyXLlF6PexpHQZK76XloaHhrIagBibfJqvJlp4XoKeDWArjavG4r9ddz139uAIaFc01tw8QF9jOqxfoX2p7G1JWCvsD/SEzmubHZSu4OZCC8htcwgIGIXlx+s57IH0cUeqlR3iZXcaU1S7Y8q3IbaivhX/3U7Zg9arz91J2sb2TdTIBzCuSeE0wssusMLH7Lwyy2kA2KnLSX0i4pPaT8bG0dOn/d0S4zCDAaMVse0ktV7UKKxyEONABkksOSSGgZx6DGoNVvcHvJcp0MT59/dolRckLybhlQHbLtIwkhC3f8Uuf2cehR8gYJ9loOIcpqSOUm8PSHHaQkYmkfDFwWTBKJx/GbEZ3zvqZWZSlfomzarD3ZWK5bBhoSlPS1zlqmqzK6r5kcvDz+jhuLFmsGk4U6bRyHYsaEmiEy0Fv14Jm0iN1c+LN7qpHTbzFjPq4CxFm5cQHeyjPxwsjnhXstfFLxo23LWqdYsbRjBScM9h6r0zqBzEPhz50e+BZ4/hWFYiGnsJwdBFiRkO9o8uL8bp6QjIxk1k+WK/+AMAL0bFGB30BinIP1clDCvUjckVQ0D9V9ckoKiLtuN1tMYqOtZfUix+r7QA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe: xe_bo_move_dmabuf() leaves dangling xe_tt->sg on
  error
- [Medium] drm/xe: read_gmdid() VF media fallback runs noisy GuC
  bootstrap retries
- [Low] drm/xe: sysctrl_media_drop() orphans early-initialized media GT
  resources
--

commit e73a0c670229177594922b4441b5e86f9e0b70de
Author: Stuart Summers <stuart.summers@intel.com>

drm/xe: Work around media 52-bit limitation on CRI

This commit disables media by default on Crescent Island due to its 46-bit
GPA limitation, and when media is enabled via configfs, clamps the device D=
MA
mask to 46 bits, rejects out-of-range dma-bufs, and coordinates media
defeature with the System Controller.  It also allows SR-IOV VFs to continue
without media if the PF has not enabled it.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index c89b39b503fe1..3d3070d3bfedf 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -888,6 +914,16 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_objec=
t *ttm_bo,
>  	if (IS_ERR(sg))
>  		return PTR_ERR(sg);
> =20
> +	/*
> +	 * Wa_22023247043: Make sure the incoming DMA addresses are within
> +	 * the target device supported width.
> +	 */
> +	ret =3D xe_bo_dmabuf_check_sg(xe, sg);
> +	if (ret) {
> +		dma_buf_unmap_sgt(attach, sg, DMA_BIDIRECTIONAL);
> +		return ret;
> +	}
> +
>  	ttm_bo->sg =3D sg;
>  	xe_tt->sg =3D sg;

[Severity: Medium]
Can this error path leave a dangling pointer in xe_tt->sg?

Earlier in xe_bo_move_dmabuf(), unmapping a prior attachment clears
ttm_bo->sg to NULL without clearing xe_tt->sg.  When a dynamic dma-buf
relocates above the 46-bit mask on re-validation, xe_bo_dmabuf_check_sg()
returns early with xe_tt->sg still pointing to the freed sg_table.

This violates the invariant in xe_bo_dma_unmap_pinned() and
xe_ttm_bo_delete_mem_notify() that both pointers are cleared together and
makes xe_bo_sg() return a freed pointer.  Both unmap paths in
xe_bo_move_dmabuf() should clear xe_tt->sg =3D NULL alongside ttm_bo->sg.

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

[Severity: Medium]
Does falling back on -ETIMEDOUT / -ENOLINK here trigger the full GuC
bootstrap retry timeouts and spurious error telemetry during healthy VF
probes?

When a PF disables media (via configfs on any SR-IOV platform, or on CRI
when the PF drops media), a VF probing with media allowed runs
vf_reset_guc_state(), which retries guc_action_vf_reset() up to 10 times
on -ETIMEDOUT (>=3D 500 ms), or 3 waits plus 2 FLR sleeps (>=3D 662 ms) when
the reply reads 0.

Because sriov_add_vfs() probes VFs sequentially, that stall scales
linearly with num_vfs.  Each failed attempt also calls xe_log_err(),
logging up to 10 SIGID=3D104 errors and, on CRI where VFs keep
has_driver_cper set, emitting up to 10 recoverable CPER records.

Using a quiet single-attempt probe for optional GMDID_MEDIA detection
would avoid both the per-VF stall and the spurious fault telemetry.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.c b/drivers/gpu/drm/xe/xe_sysc=
trl.c
> index d362e8156fca2..33d836f9ce3a4 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl.c
> +++ b/drivers/gpu/drm/xe/xe_sysctrl.c

[ ... ]

> +static void sysctrl_media_drop(struct xe_device *xe)
> +{
> +	struct xe_tile *tile;
> +	u8 id;
> +
> +	xe->info.media_allowed =3D false;
> +	xe->info.media_verx100 =3D 0;
> +	xe->info.media_name =3D "none";
> +
> +	for_each_tile(tile, xe, id) {
> +		if (!tile->media_gt)
> +			continue;
> +
> +		tile->media_gt =3D NULL;
> +		xe->info.gt_count--;
> +	}
> +}

[Severity: Low]
Does sysctrl_media_drop() leave early-initialized media GT resources
orphaned until driver unbind?

xe_sysctrl_media_probe() runs in xe_device_probe() after alloc_media_gt()
and xe_gt_init_early() have already created the media GT's three
WQ_MEM_RECLAIM ordered workqueues (ordered_wq, tlb_inval.job_wq, g2h_wq),
per-CPU stats, and SR-IOV PF metadata and relay mempool.

When ATS defeature fails on older firmware and sysctrl_media_drop() only
clears tile->media_gt, those workqueues, rescuer kthreads, and allocations
stay pinned for the lifetime of the bound device, and
xe_device_force_wake_stop() no longer visits the dropped GT on remove.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216215837.8923=
5-5-stuart.summers@intel.com?part=3D2

