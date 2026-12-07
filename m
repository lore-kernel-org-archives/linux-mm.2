Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA4EA606A33D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 06:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqJIO9zu
Received: by kanga.kvack.org (Postfix)
	id D11466B05B5; Mon,  7 Dec 2026 01:42:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CC2906B05B7; Mon,  7 Dec 2026 01:42:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB22D6B05B8; Mon,  7 Dec 2026 01:42:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8FDF86B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:42:41 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 217B8140206
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:42:39 +0000 (UTC)
X-FDA: 85516243638.11.0AD338D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 53C6F1C0006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:42:37 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DqJIO9zu;
	spf=pass (imf21.hostedemail.com: domain of chleroy@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=chleroy@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796625757;
	b=ai180ozYh/NNvbdaWcE9WBAyDPcBQMkP5E7lDzI/ZD4OtV30FjugRu3QfxgF0CMrWKkiJ/
	+o6e7ZYoAjZHVvgOeKwjTh8xA+YH9IBeCdnQlhjp80toCXtdImhsNXC8CvLoleeG9BNlNZ
	GJp0dV3duEv0mPr7W7XF4MCWBM7BFvE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796625757;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fqlFaeaGOlZg0J2htee29t1trP2Zg9hrI4PDrKKX5tA=;
	b=nq/ZJ+Whh2Fnf/3+nT7i7/Olsu0bacavyHyOrVklxeFRe4sAwmwcEN2/1/iRWLFC2kvtwi
	HHaH99Hq5Lgp3mHVbtFYyMGTeL4IV/AvYOlgMjPmgB2i5BHm4xj8o62Ii1O+CUXX/YBnCK
	PngEMYeAxxQW09O3bsGLe1yXSk4jjBc=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DqJIO9zu;
	spf=pass (imf21.hostedemail.com: domain of chleroy@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=chleroy@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AD9E060106;
	Mon,  7 Dec 2026 06:42:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A195D1F0093B;
	Mon,  7 Dec 2026 06:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796625756;
	bh=fqlFaeaGOlZg0J2htee29t1trP2Zg9hrI4PDrKKX5tA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DqJIO9zup+NPnTvtTTlRpVmMPZvJNGWZtgOU9DYJgDIpT/xv8kTKoITAF8ANV98Dc
	 dZhVOyPCsUdQfarGkIR1KPhmEkH5stCSWJrVshskwq8WBAEHDCV5dz5roZ/J5F9LUm
	 HFUNJfhtf4XY2kORIrWjs2d8WJvSb51r+5V1bPZvZS9gsl6DxrOA8pU3bb0/1rrt4+
	 OW2hEDRgeyu9WzXEsn56l1A1r24eAYI2+ftDt4yHQEyqdOrAO5H6op9RB/w+ghPBje
	 /Hiwsu5KPxWT1UVaD0DRGLNsXxJHIxwszCumxcWsj3IFKHlnLHldep4p2RCkkVqA9c
	 VaoC1qhCwUXMg==
Message-ID: <07f3aae8-bc8d-4ae2-896c-41570da14368@kernel.org>
Date: Mon, 7 Dec 2026 07:42:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] treewide: fix typo "accomodate"
To: Yiyu Zhou <yiyu@yiyuzhou.io>, Andrew Morton <akpm@linux-foundation.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Jonathan Hunter <jonathanh@nvidia.com>, Sunil Goutham
 <sgoutham@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Ratheesh Kannoth <rkannoth@marvell.com>, Geetha sowjanya
 <gakula@marvell.com>, Subbaraya Sundeep <sbhatta@marvell.com>,
 Alex Austin <alex.austin@amd.com>, Andy Moreton <andy.moreton@amd.com>,
 Brian Norris <briannorris@chromium.org>,
 Francesco Dolcini <francesco@dolcini.it>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Nilesh Javali <njavali@marvell.com>,
 GR-QLogic-Storage-Upstream@marvell.com, Theodore Ts'o <tytso@mit.edu>,
 Jan Kara <jack@suse.cz>, Trond Myklebust <trondmy@kernel.org>,
 Anna Schumaker <anna@kernel.org>,
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Kees Cook <kees@kernel.org>,
 linuxppc-dev@lists.ozlabs.org, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
 linux-net-drivers@amd.com, linux-wireless@vger.kernel.org,
 linux-scsi@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-nfs@vger.kernel.org, linux-i2c@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org
References: <20261207012226.3663099-1-yiyu@yiyuzhou.io>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261207012226.3663099-1-yiyu@yiyuzhou.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 53C6F1C0006
X-Rspamd-Server: rspam03
X-Stat-Signature: igdtcuiu55t13u7qmm7i7zc6b53y73wm
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_PDS_OTHER_BAD_TLD,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796625757-441528
X-HE-Meta: U2FsdGVkX1/WYgajYFWwwou+BwUaYjJX2xnrErxVx6AxxrY06NCJ+4usNaQxu/11SQNA6yra1+Ix5p18/z9nmUsd7bcqFqwvMKW/EbVSM54/GRinOt6c0xTsic1nnsUeYSnSLdjlIWTEvZIt87ITZ9dmptrKgH5JwVjq8tIu4DsBgN9fqPl9bU6aisHAzRNUetlTBw2pThrQwLCpK4s6Ql4c/v5tu3YHFL0DdStlV9xV8sTbY0vm6mJ9Ylr038Lsv2v4qpYbGy0tp0V0FpcwVRaH+Uw/XJJvQ8EYcvjQx1Xudr59cwzYGe3fBKik6j32DT6AolFNWr7OjG4OgY+BDvr/wM5blF9cf1IlPN+5L6YlEP8h4xrVYH3XwfscK7y+S+qn7W6kYeIJaY1uF++Z8U4FOowjQMlHdAkaqUPj3lLVkBBRBLEYxIcoX11fYqAJZ9LYsq+na8oD6PfFHszzC+q2dmy9Uomxva5XlDz4MefK/1up4VAwlmlzKH9BIRg11BCZySNuli71z4igKTfEFcYkpvv2xEFyOLhv7e6hAbI0yLEqnBkWRcFVVf6SQwgwDJ3rFlXrbn7ZoJsBlDiv1S/qY0GX8W1ckSMHxQde+SXfGbmf2Sddy+Wo0lzQ64qafof1cBdQvaa4gbU/MONmjmSmWd4evW7ud7onJUvlAPZl/vw4XVmwWnMNGatpblKIVJFfGBhDZLYV7Bji3+JlKXvv0hjPhoPD8Y1eQW3jdaQTqe9hr8dzgisXBnXrc9HmL+gBePlzcwiBiLhqf2GeetJfS2T7LkTrRWntxDyV8PTodfgdYmKBewQZsHfpWMh+kKbK50kaEOUnR50dxTqVhtmVKkzl2SdE+1eDBvEJKy2W9Fc91On+DIU6YUOCPeyN1g7LK+OGqFsh8M/tUiAQ9Dtpq7vRbqTOgoA5Fe1qNumLCaf1lGTSsdv29HZZv6kFzSXfqnl3PYbnrznBTaS
 VlnWIrrF
 +mb/mHrnLFiX2EgIXTAVRiXzQ/CV/ONTVjisW9mHf1L51lEBjZWxknNQ1MjH+rfVa8oZ4puaOsdS3fvoH87NiPnMwmIQMdcmKw5Vg5hPe3MD70h8Szwun+K7jmkk8wqcv2dcSCvC8nefyO/X/xf43N6lYE41Vj4JO8zUWMwCcKYH0r4irCpPAuLp0I27pEoqAJb9xLBMaqqoaDYDq9wKgmP5ogrxDtI/Ewy2hoTahpmE9JJ6QKSX9U2YhTdT6iGB85WdQOHhEaTsYasRhFU8dunZvzTGbI9j8jhc5UE6ABCP1W4vXMG6+wEWoeIOv3Bu8Bip/4ZATVndJrnnyhq+9xYAfrI1aHDNb5O97R9rvmWc/yrc2/ICeD7RLivPOFd4jmbR0xz8kFnVR1S+urOXvH60dj0MG9246PTPFKkrznd0EWWQc8DNx+schmICKXjDgCF1R9DY2dW1LlW9Dro+ME1YNb91IQcxUpKzssY2liAjhmbKFbZlq/Hi2NdVPSKs+dxWqGzJzWTjPdhHWhJIqDoX79PZ5Up8fJvFUEodOtu96uLc3HK3sNRRs/M8W3XzwT77QjRumJawJri/8+0lYMw9yWSzbwsdMHfNxNYSOqwSmWYRqP+ulUw8uHoUCOC2xpaBYtfU5guCdCcnNW3KdjsTHZhdHP+XyjZQxxjwT0XGzGs56ShWjC7vLGVNiHORtlxqMgdEbFrTFg7Sxizo4W3Ru8vwf8Yjxp+HAYkaF9Jyadb5h7jxcp1Nc+WcobKn2JXd5VARwbTUdPXkjqpLdWKWE1g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 07/12/2026 à 02:22, Yiyu Zhou a écrit :
> [Vous ne recevez pas souvent de courriers de yiyu@yiyuzhou.io. Découvrez pourquoi ceci est important à https://aka.ms/LearnAboutSenderIdentification ]
> 
> Correct "accomodate", "accomodated" and "accomodation" to their proper
> spellings. scripts/spelling.txt already lists this typo for checkpatch.
> 
> All changes are in comments. The copy of include/uapi/linux/elf.h under
> tools/ is left alone, as tools/include/uapi/README asks; the perf tools
> maintainers sync it separately.
> Signed-off-by: Yiyu Zhou <yiyu@yiyuzhou.io>

What is the real added value of such a splat ?

It will only introduce a churn and make use of 'git blame' more painful.


> ---
>   arch/powerpc/mm/book3s64/hash_native.c                | 2 +-
>   drivers/gpu/drm/amd/amdgpu/vce_v1_0.c                 | 2 +-
>   drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c       | 2 +-
>   drivers/gpu/drm/tegra/hdmi.c                          | 2 +-
>   drivers/net/ethernet/cavium/thunder/nicvf_queues.c    | 2 +-
>   drivers/net/ethernet/marvell/octeontx2/af/rvu_cn10k.c | 2 +-
>   drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c   | 4 ++--
>   drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c   | 6 +++---
>   drivers/net/ethernet/sfc/siena/mcdi_pcol.h            | 2 +-
>   drivers/net/wireless/marvell/mwifiex/pcie.c           | 2 +-
>   drivers/scsi/atp870u.c                                | 2 +-
>   drivers/scsi/qla2xxx/qla_iocb.c                       | 4 ++--
>   fs/jbd2/transaction.c                                 | 2 +-
>   fs/nfs/flexfilelayout/flexfilelayout.c                | 2 +-
>   include/linux/i2c-atr.h                               | 2 +-
>   include/linux/time64.h                                | 2 +-
>   include/uapi/linux/elf.h                              | 2 +-
>   lib/rcuref.c                                          | 2 +-
>   18 files changed, 22 insertions(+), 22 deletions(-)
> 
> diff --git a/arch/powerpc/mm/book3s64/hash_native.c b/arch/powerpc/mm/book3s64/hash_native.c
> index ab2a80e59011..dac0ce89b4af 100644
> --- a/arch/powerpc/mm/book3s64/hash_native.c
> +++ b/arch/powerpc/mm/book3s64/hash_native.c
> @@ -75,7 +75,7 @@ static inline unsigned long  ___tlbie(unsigned long vpn, int psize,
>           * We need 14 to 65 bits of va for a tlibe of 4K page
>           * With vpn we ignore the lower VPN_SHIFT bits already.
>           * And top two bits are already ignored because we can
> -        * only accomodate 76 bits in a 64 bit vpn with a VPN_SHIFT
> +        * only accommodate 76 bits in a 64 bit vpn with a VPN_SHIFT
>           * of 12.
>           */
>          va = vpn << VPN_SHIFT;
> diff --git a/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c b/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
> index f8ad4688c58f..a196f37b549a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
> @@ -550,7 +550,7 @@ static int vce_v1_0_early_init(struct amdgpu_ip_block *ip_block)
>    * Ensure that the VCPU BO has a 32-bit GPU address,
>    * or return an error code when that isn't possible.
>    *
> - * To accomodate that, we put GART to the LOW address range
> + * To accommodate that, we put GART to the LOW address range
>    * and reserve some GART pages where we map the VCPU BO,
>    * so that it gets a 32-bit address.
>    *
> diff --git a/drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c b/drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c
> index 72fc28feefb2..ff2da754ff40 100644
> --- a/drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c
> +++ b/drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c
> @@ -895,7 +895,7 @@ enum dmub_status dmub_srv_hw_init(struct dmub_srv *dmub,
>          cw4.region.top = cw4.region.base + mail_fb->size;
> 
>          /**
> -        * Doubled the mailbox region to accomodate inbox and outbox.
> +        * Doubled the mailbox region to accommodate inbox and outbox.
>           * Note: Currently, currently total mailbox size is 16KB. It is split
>           * equally into 8KB between inbox and outbox. If this config is
>           * changed, then uncached base address configuration of outbox1
> diff --git a/drivers/gpu/drm/tegra/hdmi.c b/drivers/gpu/drm/tegra/hdmi.c
> index 54880e5d5256..6cd95f87ca3f 100644
> --- a/drivers/gpu/drm/tegra/hdmi.c
> +++ b/drivers/gpu/drm/tegra/hdmi.c
> @@ -520,7 +520,7 @@ static int tegra_hdmi_setup_audio(struct tegra_hdmi *hdmi)
> 
>          /*
>           * Tegra30 and later use a slightly modified version of the register
> -        * layout to accomodate for changes related to supporting HDA as the
> +        * layout to accommodate for changes related to supporting HDA as the
>           * audio input source for HDMI. The source select field has moved to
>           * the SOR_AUDIO_CNTRL0 register, but the error tolerance and frames
>           * per block fields remain in the AUDIO_CNTRL0 register.
> diff --git a/drivers/net/ethernet/cavium/thunder/nicvf_queues.c b/drivers/net/ethernet/cavium/thunder/nicvf_queues.c
> index 3ffa672ca29f..8e5a7756f8ab 100644
> --- a/drivers/net/ethernet/cavium/thunder/nicvf_queues.c
> +++ b/drivers/net/ethernet/cavium/thunder/nicvf_queues.c
> @@ -178,7 +178,7 @@ static inline int nicvf_alloc_rcv_buffer(struct nicvf *nic, struct rbdr *rbdr,
>   {
>          struct pgcache *pgcache = NULL;
> 
> -       /* Check if request can be accomodated in previous allocated page.
> +       /* Check if request can be accommodated in previous allocated page.
>           * But in XDP mode only one buffer per page is permitted.
>           */
>          if (!rbdr->is_xdp && nic->rb_page &&
> diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_cn10k.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_cn10k.c
> index fa4ea1258d29..3ff613f6d3c9 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_cn10k.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_cn10k.c
> @@ -337,7 +337,7 @@ int rvu_set_channels_base(struct rvu *rvu)
>          /* If programmable channels are present then configure
>           * channels such that all channel numbers are contiguous
>           * leaving no holes. This way the new CPT channels can be
> -        * accomodated. The order of channel numbers assigned is
> +        * accommodated. The order of channel numbers assigned is
>           * LBK, SDP, CGX and CPT. Also the base channel number
>           * of a block must be multiple of number of channels
>           * of the block.
> diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
> index 199723d5ec94..5505bb0a8c72 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
> @@ -2168,7 +2168,7 @@ static int nix_check_txschq_alloc_req(struct rvu *rvu, int lvl, u16 pcifunc,
>                  return 0;
>          }
> 
> -       /* Get free SCHQ count and check if request can be accomodated */
> +       /* Get free SCHQ count and check if request can be accommodated */
>          if (hw->cap.nix_fixed_txschq_mapping) {
>                  nix_get_txschq_range(rvu, pcifunc, link, &start, &end);
>                  schq = start + (pcifunc & RVU_PFVF_FUNC_MASK);
> @@ -2302,7 +2302,7 @@ int rvu_mbox_handler_nix_txsch_alloc(struct rvu *rvu,
>          mutex_lock(&rvu->rsrc_lock);
> 
>          /* Check if request is valid as per HW capabilities
> -        * and can be accomodated.
> +        * and can be accommodated.
>           */
>          for (lvl = 0; lvl < NIX_TXSCH_LVL_CNT; lvl++) {
>                  rc = nix_check_txschq_alloc_req(rvu, lvl, pcifunc, nix_hw, req);
> diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
> index 7fadd0e1329c..0124d1ea09f0 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
> @@ -3067,7 +3067,7 @@ npc_get_mcam_search_range_priority(struct npc_mcam *mcam,
>           * - If reference entry is not in hprio zone then
>           *      search range: ref_entry to end.
>           * - If reference entry is in hprio zone and if
> -        *   request can be accomodated in non-hprio zone then
> +        *   request can be accommodated in non-hprio zone then
>           *      search range: 'start of middle zone' to 'end'
>           * - else search in reverse, so that less number of hprio
>           *   zone entries are allocated.
> @@ -3094,7 +3094,7 @@ npc_get_mcam_search_range_priority(struct npc_mcam *mcam,
>           * - If reference entry is not in lprio zone then
>           *      search range: 0 to ref_entry.
>           * - If reference entry is in lprio zone and if
> -        *   request can be accomodated in middle zone then
> +        *   request can be accommodated in middle zone then
>           *      search range: 'hprio_end' to 'lprio_start'
>           */
> 
> @@ -3242,7 +3242,7 @@ static int npc_mcam_alloc_entries(struct npc_mcam *mcam, u16 pcifunc,
>          hp_fcnt = npc_mcam_get_free_count(mcam->bmap, 0, mcam->hprio_end);
>          fcnt = mcam->bmap_fcnt - lp_fcnt - hp_fcnt;
> 
> -       /* Check if request can be accomodated in the middle zone */
> +       /* Check if request can be accommodated in the middle zone */
>          if (fcnt > req->count) {
>                  start = mcam->hprio_end;
>                  end = mcam->lprio_start;
> diff --git a/drivers/net/ethernet/sfc/siena/mcdi_pcol.h b/drivers/net/ethernet/sfc/siena/mcdi_pcol.h
> index b81b0aa460d2..0d91f4f36298 100644
> --- a/drivers/net/ethernet/sfc/siena/mcdi_pcol.h
> +++ b/drivers/net/ethernet/sfc/siena/mcdi_pcol.h
> @@ -6861,7 +6861,7 @@
>   /***********************************/
>   /* MC_CMD_CLP
>    * Perform a CLP related operation, see SF-110495-PS for details of CLP
> - * processing. This command has been extended to accomodate the requirements of
> + * processing. This command has been extended to accommodate the requirements of
>    * different manufacturers which are to be found in SF-119187-TC, SF-119186-TC,
>    * SF-120509-TC and SF-117282-PS.
>    */
> diff --git a/drivers/net/wireless/marvell/mwifiex/pcie.c b/drivers/net/wireless/marvell/mwifiex/pcie.c
> index ecbe864b0797..061ee3e2a8ca 100644
> --- a/drivers/net/wireless/marvell/mwifiex/pcie.c
> +++ b/drivers/net/wireless/marvell/mwifiex/pcie.c
> @@ -1403,7 +1403,7 @@ static int mwifiex_pcie_send_data_complete(struct mwifiex_adapter *adapter)
>    * are filled with payload length and payload type. Then this payload
>    * is mapped to PCI device memory. Tx ring pointers are advanced accordingly.
>    * Download ready interrupt to FW is deffered if Tx ring is not full and
> - * additional payload can be accomodated.
> + * additional payload can be accommodated.
>    * Caller must ensure tx_param parameter to this function is not NULL.
>    */
>   static int
> diff --git a/drivers/scsi/atp870u.c b/drivers/scsi/atp870u.c
> index c608d22ad2c6..ed00d3625467 100644
> --- a/drivers/scsi/atp870u.c
> +++ b/drivers/scsi/atp870u.c
> @@ -1127,7 +1127,7 @@ static void tscam(struct Scsi_Host *host, bool wide_chip, u8 scam_on)
>                          }
>          while (1) {
>          /*
> -        * The funny division into multiple delays is to accomodate
> +        * The funny division into multiple delays is to accommodate
>           * arches like ARM where udelay() multiplies its argument by
>           * a large number to initialize a loop counter.  To avoid
>           * overflow, the maximum supported udelay is 2000 microseconds.
> diff --git a/drivers/scsi/qla2xxx/qla_iocb.c b/drivers/scsi/qla2xxx/qla_iocb.c
> index 88bae1166a24..62e85531a3ce 100644
> --- a/drivers/scsi/qla2xxx/qla_iocb.c
> +++ b/drivers/scsi/qla2xxx/qla_iocb.c
> @@ -4425,7 +4425,7 @@ qla25xx_build_bidir_iocb(srb_t *sp, struct scsi_qla_host *vha,
> 
>                  /* Allocate additional continuation packets */
>                  if (avail_dsds == 0) {
> -                       /* Continuation type 1 IOCB can accomodate
> +                       /* Continuation type 1 IOCB can accommodate
>                           * 5 DSDS
>                           */
>                          cont_pkt = qla2x00_prep_cont_type1_iocb(vha,
> @@ -4448,7 +4448,7 @@ qla25xx_build_bidir_iocb(srb_t *sp, struct scsi_qla_host *vha,
> 
>                  /* Allocate additional continuation packets */
>                  if (avail_dsds == 0) {
> -                       /* Continuation type 1 IOCB can accomodate
> +                       /* Continuation type 1 IOCB can accommodate
>                           * 5 DSDS
>                           */
>                          cont_pkt = qla2x00_prep_cont_type1_iocb(vha,
> diff --git a/fs/jbd2/transaction.c b/fs/jbd2/transaction.c
> index 85d84d909f78..505a65ac3970 100644
> --- a/fs/jbd2/transaction.c
> +++ b/fs/jbd2/transaction.c
> @@ -203,7 +203,7 @@ static int jbd2_max_user_trans_buffers(journal_t *journal)
>    * Note: because j_state_lock may be dropped depending on the return
>    * value, we need to fake out sparse so ti doesn't complain about a
>    * locking imbalance.  Callers of add_transaction_credits will need to
> - * make a similar accomodation.
> + * make a similar accommodation.
>    */
>   static int add_transaction_credits(journal_t *journal, int blocks,
>                                     int rsv_blocks)
> diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c b/fs/nfs/flexfilelayout/flexfilelayout.c
> index 5c289737366f..f3b76c1f87ef 100644
> --- a/fs/nfs/flexfilelayout/flexfilelayout.c
> +++ b/fs/nfs/flexfilelayout/flexfilelayout.c
> @@ -135,7 +135,7 @@ static int decode_nfs_fh(struct xdr_stream *xdr, struct nfs_fh *fh)
>    * I.e., kerberos is not supported to the DSes, so no pricipals.
>    *
>    * That means that one common function will suffice, but when
> - * principals are added, this should be split to accomodate
> + * principals are added, this should be split to accommodate
>    * calls to both nfs_map_name_to_uid() and nfs_map_group_to_gid().
>    */
>   static int
> diff --git a/include/linux/i2c-atr.h b/include/linux/i2c-atr.h
> index b52a7b9ec536..3f4d5dca5394 100644
> --- a/include/linux/i2c-atr.h
> +++ b/include/linux/i2c-atr.h
> @@ -24,7 +24,7 @@ struct i2c_atr;
>    * @I2C_ATR_F_STATIC: ATR does not support dynamic mapping, use static mapping.
>    *                    Mappings will only be added or removed as a result of
>    *                    devices being added or removed from a child bus.
> - *                    The ATR pool will have to be big enough to accomodate all
> + *                    The ATR pool will have to be big enough to accommodate all
>    *                    devices expected to be added to the child buses.
>    * @I2C_ATR_F_PASSTHROUGH: Allow unmapped incoming addresses to pass through
>    */
> diff --git a/include/linux/time64.h b/include/linux/time64.h
> index 9934331c7b86..49f8f25e4644 100644
> --- a/include/linux/time64.h
> +++ b/include/linux/time64.h
> @@ -36,7 +36,7 @@ struct itimerspec64 {
>    * Limits for settimeofday():
>    *
>    * To prevent setting the time close to the wraparound point time setting
> - * is limited so a reasonable uptime can be accomodated. Uptime of 30 years
> + * is limited so a reasonable uptime can be accommodated. Uptime of 30 years
>    * should be really sufficient, which means the cutoff is 2232. At that
>    * point the cutoff is just a small part of the larger problem.
>    */
> diff --git a/include/uapi/linux/elf.h b/include/uapi/linux/elf.h
> index ee30dcd80901..91995dbd3ad3 100644
> --- a/include/uapi/linux/elf.h
> +++ b/include/uapi/linux/elf.h
> @@ -408,7 +408,7 @@ typedef struct elf64_shdr {
>   #define NT_AUXV                6
>   /*
>    * Note to userspace developers: size of NT_SIGINFO note may increase
> - * in the future to accomodate more fields, don't assume it is fixed!
> + * in the future to accommodate more fields, don't assume it is fixed!
>    */
>   #define NN_SIGINFO      "CORE"
>   #define NT_SIGINFO      0x53494749
> diff --git a/lib/rcuref.c b/lib/rcuref.c
> index 5bd726b71e39..6e7aa8dea2c3 100644
> --- a/lib/rcuref.c
> +++ b/lib/rcuref.c
> @@ -147,7 +147,7 @@
>    * All reference count increment/decrement operations are unconditional and
>    * only verified after the fact. This optimizes for the good case and takes
>    * the occasional race vs. a dead or already saturated refcount into
> - * account. The saturation and dead zones are large enough to accomodate
> + * account. The saturation and dead zones are large enough to accommodate
>    * for that.
>    *
>    * Memory ordering
> --
> 2.56.1
> 
> 


