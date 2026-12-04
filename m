Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D104606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMYH9FY2
Received: by kanga.kvack.org (Postfix)
	id AB2D56B05B8; Fri,  4 Dec 2026 07:01:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A8A666B05BA; Fri,  4 Dec 2026 07:01:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A05E6B05BE; Fri,  4 Dec 2026 07:01:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7626E6B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:01:36 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 05D81A7E0F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:01:36 +0000 (UTC)
X-FDA: 85506160992.05.3D1A352
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 6B3F1180011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:01:33 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gMYH9FY2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796385693;
	b=iq7i40lFPrqwVn5E3xPzPQUrTRvKvtEKljFlzL+9021ybxhRRCP0a6EO+1XwTKxZV+Jgpi
	6kwfj+9W05x8WHNBOYVhRqPMxil92jSPh8mQncy86+NjvMgEgL3QlP+Cp2w+jNpZWZJKnh
	tSRGhotIIVRvlk/GO/koOvz9JPDaa8g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796385693;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Sx/CgX0FljWO8mnMlRdV9qzxTA2GzCeYyUWj6y+ShpU=;
	b=ioAcoCxfI7sqjOeAeZ2intc/1uOytOp5LsI+AHfXsT3/Cm/jlyFw4bvH204wDSCsB83lI2
	FyFqvYbCgGiWhnIl81w5w03xnttRtdc9uHCWfGI8Op/L3mVpWl6od1pyM8SyPrjM6YLUZl
	UZSHOMnyDxYRgd6s0ug7D2w9dqseu8Y=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gMYH9FY2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C77BE62196;
	Fri,  4 Dec 2026 12:01:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6CE1F00897;
	Fri,  4 Dec 2026 12:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385692;
	bh=Sx/CgX0FljWO8mnMlRdV9qzxTA2GzCeYyUWj6y+ShpU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gMYH9FY22ghJUrqrfTc7OveXd5r82x+9O0Dko8wWurMnv0Pvr23sXnP3Slh96V3c1
	 WESknNeEa4kvgt/tIdcjF3iIWNEbU1H9QNgj684FjTSWDow4YU7KhndY7I+SceoIcr
	 PemVYi7YKHhD5jMnabdBZUeZkzZE1rVlMmL6wst95MEFFw31Mh0CqMzShb1f3NVvrA
	 dtaIYc4XK6Rje8RthXl5BhaAJUW+GUjHfzXXbxKPnB/08s591LEGKEkuM/nzXQI30g
	 8dFFF9iWoZDxBByRKXRbgWaZyMky+ApMzZQNcUYycP+gB1L0TXwAc9RvuHoCoU4Lm7
	 l6mfJUNEgcBBg==
Message-ID: <sashiko-outbox-249744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] vhost: account the per-device kernel allocations to
 memcg
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tao Cui" <cui.tao@linux.dev>, "Michael S. Tsirkin" <mst@redhat.com>
Cc: "Jason Wang" <jasowangio@gmail.com>, =?utf-8?b?RXVnZW5pbyBQw6lyZXo=?= <eperezma@redhat.com>, "Stefan
 Hajnoczi" <stefanha@redhat.com>, "Stefano Garzarella" <sgarzare@redhat.com>, "Bobby
 Eshleman" <bobbyeshleman@meta.com>, "Mike Christie" <michael.christie@oracle.com>, "Andrey
 Drobyshev" <andrey.drobyshev@virtuozzo.com>, virtualization@lists.linux.dev, kvm@vger.kernel.org, linux-mm@kvack.org, akpm@linux-foundation.org, cuitao@kylinos.cn
In-Reply-To: <20261203120106.2607381-1-cui.tao@linux.dev>
References: <20261203120106.2607381-1-cui.tao@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 12:01:31 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ptjekr1ssjiezjxgh659z8psf7y3zf6c
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6B3F1180011
X-HE-Tag: 1796385693-755100
X-HE-Meta: U2FsdGVkX1+G0sYTooCiSjf9ugvsSmzyYZHmhz/XZ5s7Tv2fQ8KNCRbZUs1BAoSa3H8AGoFWcvghxoQ8gC0/hiqw8wMaGay8IHAvs+Tbq8uGPQSWB0Yqq69SyOjXeLUXk6/pLA0srv0oRgAml+t4ztcfpkPNlpM2hxlynCsadfh0rzSPcadVj9wkVW3qTAHxWFNwtvsS02oX0FlX8CV0AuDE491UloHF1l3HvZeQ6/OUbxCCRh4YvruRk2zvTemqzoBGQU7+dRX5YVn3OAZGvcNyQOoG2mSAqfbCRMqkDMDyEHi+Fkg5YU1n2fX1PcZTs643HlSLT2P/TrsjU/SbQqw/FmfRz2lFTkM9cmd6OgqSdrJueMKmrXc5Z2DlZmjqU3DHSWsMBDZPQevb5U6hHDcDMOEpYDXQYM1LyPB1iVTHdhiP1fgMQvxnLm6LAoeqxqcXmCp7tMZoLbW1KflduES7qeSiFSf97eJyvzSxzrq5eZ0jZr9wfWvR0Jjxu7DnT84C0DeIZOzAzF9d9jF973nr6cD/Z2SL+bTojxzedJGs7/HyWg6sF0tNayMzY3la9J6Q2SSdCSeUOEHbBOIcI/aCf1QzBX0nQuPxb+whj9V/it8kJaCRuZI9PeyNavrL7BgfErsm6lgrCiqlI5YAEXRC1biX4HVlEHTW7aEERcqfxkelnqWz3Vjxa4xO/GgYkbuAXLAZOS7E3cqv0Wgzy1RD/xZhqv6m9W8PuwQvwgOHc4I+ycfx95q8WvTYIGfiff678wxyaBxHyEbh50X4P3se+EYzMF2yA99xpxKHFYlN+/FVNytVGoOobRSBlVHEb7E5YRhECTUP4DSKKryB5IAXCwZVDIZ4FJcVMGeHVIUgDuYRIpKScpE4Mk1KDBFB37m6EEPRdEvY8aLh6WMJR5DYPCOeET3lxnir6rc8xRi+XYhoFBEujXxsFj+Dy5KzynRMkxg/Y3lFRfnvs95
 UVA51uj9
 eP7AhLOK57oRAM+n1V4xn9VKCLhUXAlbSnTaAvh4jCX46UdYqm/syCNQDGuuwzn1+v9WIq+ui0krBzv8wQWIDSB68RaNEt6BrMMwW9GfCBFDMSxM75ozD9XFZDcdz+kqMZtq60tKSpoyyOIg0oT9hFtiVJdZQggpyD56BPfiBirkI2ZRoCa+uAaPeJ6i4vdoYcGjqjuSrhxNzJh/YBt2K+TLUMPjE4xSJiGluDGLDC79KnIX8p5zZH1987efV58IGkfkGKcG10OsO39DHwMM1fl9FuFzwdXPkY0fM8T/mwyTexobJHnONGk4yzd77+Kf63qQ/CPUhHe+6wYpIdFCsYKKE9JwDaiZad3GzXJj8GV+fmFrOvdsGQQqt9nIGkcwbGws4IuVFWY7zT1NNognSi6hWLVkwtsaO4vvY8xxWpTneEnFVca8Z9/w0hnszE02SWjH6MqXH0hSekgX/rserwLEp8LB759pesFDIl7iHyJh8m0B1UMu4y5aZ0YW3lnxsI+a19Kw6EbAL4iBYT/Oz56yb0yB9l/ujHT9rq+PN+R2XbDnH/Kbw9FS3P3V5xKf5HMEwfCS/5teXiReK0Vdd1miiKtiPNPJ4Ey/KqWUnjSDJa9kiL7oEsI0fzDp+UZpd4eUDYp2yFubi5kVniti32Q6A48ePaKW8tpWJE+pOizYm4HBfZSTXhzmvycglBTVIqLi16R1u9llkKygB9Vcl9Ntco7dehFDQb+7ZP2pPiyBM3qrTA8W2x4nAJdo/VYI0TrBkKuUlTAaXWWD8orNfpK8iz7y3t83zs3Am
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] vhost/vdpa: __GFP_ACCOUNT in vhost_vdpa_probe() charges wrong
  memcg
- [Low] vhost/scsi: persistent per-vq cmd->tvc_log pool buffer left
  unaccounted
--

commit 96c8a4875392fddf28877578e29b8895152689ec
Author: Tao Cui <cuitao@kylinos.cn>

vhost: account the per-device kernel allocations to memcg

This commit adds __GFP_ACCOUNT / GFP_KERNEL_ACCOUNT to per-device
allocations across vhost core and the net, scsi, vdpa, and vsock
backends so resident kernel memory is charged to the owning memcg.

> diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
> index e44044449cef8..d70472a87eae4 100644
> --- a/drivers/vhost/scsi.c
> +++ b/drivers/vhost/scsi.c
> @@ -2000,18 +2000,19 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_=
virtqueue *vq, int max_cmds)
>  	if (svq->scsi_cmds)
>  		return 0;
> =20
> -	if (sbitmap_init_node(&svq->scsi_tags, max_cmds, -1, GFP_KERNEL,
> +	if (sbitmap_init_node(&svq->scsi_tags, max_cmds, -1, GFP_KERNEL_ACCOUNT,
>  			      NUMA_NO_NODE, false, true))
>  		return -ENOMEM;
>  	svq->max_cmds =3D max_cmds;
> =20
> -	svq->scsi_cmds =3D kzalloc_objs(*tv_cmd, max_cmds);
> +	svq->scsi_cmds =3D kzalloc_objs(*tv_cmd, max_cmds, GFP_KERNEL_ACCOUNT);
>  	if (!svq->scsi_cmds) {
>  		sbitmap_free(&svq->scsi_tags);
>  		return -ENOMEM;
>  	}
> =20
> -	svq->upages =3D kzalloc_objs(struct page *, VHOST_SCSI_PREALLOC_UPAGES);
> +	svq->upages =3D kzalloc_objs(struct page *, VHOST_SCSI_PREALLOC_UPAGES,
> +				   GFP_KERNEL_ACCOUNT);
>  	if (!svq->upages)
>  		goto out;
> =20
> @@ -2020,7 +2021,8 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_vi=
rtqueue *vq, int max_cmds)
> =20
>  		if (vs->inline_sg_cnt) {
>  			tv_cmd->sgl =3D kzalloc_objs(struct scatterlist,
> -						   vs->inline_sg_cnt);
> +						   vs->inline_sg_cnt,
> +						   GFP_KERNEL_ACCOUNT);
>  			if (!tv_cmd->sgl) {
>  				pr_err("Unable to allocate tv_cmd->sgl\n");
>  				goto out;
> @@ -2030,7 +2032,8 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_vi=
rtqueue *vq, int max_cmds)
>  		if (vhost_has_feature(vq, VIRTIO_SCSI_F_T10_PI) &&
>  		    vs->inline_sg_cnt) {
>  			tv_cmd->prot_sgl =3D kzalloc_objs(struct scatterlist,
> -							vs->inline_sg_cnt);
> +							vs->inline_sg_cnt,
> +							GFP_KERNEL_ACCOUNT);
>  			if (!tv_cmd->prot_sgl) {
>  				pr_err("Unable to allocate tv_cmd->prot_sgl\n");
>  				goto out;

[Severity: Low]
Should cmd->tvc_log in vhost_scsi_copy_cmd_log() also use
GFP_KERNEL_ACCOUNT?

drivers/vhost/scsi.c:vhost_scsi_copy_cmd_log() {
	if (!cmd->tvc_log)
		cmd->tvc_log =3D kmalloc_objs(*cmd->tvc_log, vq->dev->iov_limit);
	...
}

Although allocated lazily on the first logged command, cmd->tvc_log is
preserved across commands in vhost_scsi_get_cmd() alongside cmd->sgl and
cmd->prot_sgl, and freed with the per-vq pool in
vhost_scsi_destroy_vq_cmds().

Without accounting, enabling VHOST_F_LOG_ALL lets a container hold
16 KiB per command slot (2 MiB for a 128-entry virtqueue) outside its
memcg limit.

[ ... ]

> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index c729efd108d07..9a5bd454fe7b5 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c

[ ... ]

> @@ -1689,7 +1689,8 @@ static int vhost_vdpa_probe(struct vdpa_device *vdp=
a)
>  	    (vdpa->ngroups > 1 || vdpa->nas > 1))
>  		return -EOPNOTSUPP;
> =20
> -	v =3D kzalloc_obj(*v, GFP_KERNEL | __GFP_RETRY_MAYFAIL);
> +	v =3D kzalloc_obj(*v, GFP_KERNEL | __GFP_RETRY_MAYFAIL |
> +			__GFP_ACCOUNT);
>  	if (!v)
>  		return -ENOMEM;
> =20
> @@ -1711,7 +1712,8 @@ static int vhost_vdpa_probe(struct vdpa_device *vdp=
a)
>  	v->dev.release =3D vhost_vdpa_release_dev;
>  	v->dev.parent =3D &vdpa->dev;
>  	v->dev.devt =3D MKDEV(MAJOR(vhost_vdpa_major), minor);
> -	v->vqs =3D kmalloc_objs(struct vhost_virtqueue, v->nvqs);
> +	v->vqs =3D kmalloc_objs(struct vhost_virtqueue, v->nvqs,
> +			      GFP_KERNEL_ACCOUNT);
>  	if (!v->vqs) {
>  		r =3D -ENOMEM;
>  		goto err;

[Severity: Medium]
Won't accounting v and v->vqs in vhost_vdpa_probe() charge the wrong
memcg?

Unlike the other vhost backends that allocate device state on open(),
vhost_vdpa_probe() runs on bus probe and frees v and v->vqs only in
vhost_vdpa_release_dev() when the device is removed.

When a device is created from a non-root provisioning cgroup via
vdpa_nl_cmd_dev_add_set_doit(), v and v->vqs (~19 KiB per virtqueue) are
charged to that probing cgroup for the device's lifetime, pinning a
dying memcg if it exits and risking spurious -ENOMEM on probe.

Conversely, when probed in the root cgroup, containers opening
/dev/vhost-vdpa-N are never charged for them.  Keeping probe-time
allocations unaccounted, or moving v->vqs allocation to
vhost_vdpa_open() and vhost_vdpa_cleanup(), would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203120106.2607=
381-1-cui.tao@linux.dev?part=3D1

