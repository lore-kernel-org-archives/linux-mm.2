Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0BF9606AA6C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hg0jR5i/
Received: by kanga.kvack.org (Postfix)
	id F328E6B00EF; Thu,  3 Dec 2026 07:07:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F0A2B6B05B1; Thu,  3 Dec 2026 07:07:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF9116B05B2; Thu,  3 Dec 2026 07:07:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BA98F6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:07:37 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 40A1F40629
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:07:37 +0000 (UTC)
X-FDA: 85502547354.05.8EE58C7
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf22.hostedemail.com (Postfix) with ESMTP id AB77AC0007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:07:34 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="hg0jR5i/";
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf22.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796299655;
	b=avk3Y08q3DBulwNBbkKvc1iGtLnQX/d0Swl9IvbxI+LbpUydH6lpo2w8yWJrrhJ6ebPJho
	h3KTmO2ICsHtKDL3aMfB789OwswexXdfYQSccuwljOLtYE7gKguaNaNT04pUHeh80jZ7G6
	RpEBsyX6Jd58lWTUIo+EO/4q+I6QQu4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796299655;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E0urAu7jaUUwfABJ0h57RmnESefbsbVbMoGI2xju5oY=;
	b=7Q4n+zSii5LPSfrQKl/BLeBZcqvOkUsI40/4gzQ17w4buPhl/NYjbWgCEd9/kl+pygcZdc
	ZEacd/137YYM4dERutoevPzgc7sLvmvy8e9Kl/+ZgCH7T64IKnsKsSvWNzdeyI6OTRFA1K
	CHi2cRhQ/7LeHoU/GoqOMNdlIxnkZ+s=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="hg0jR5i/";
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf22.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796299654;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=E0urAu7jaUUwfABJ0h57RmnESefbsbVbMoGI2xju5oY=;
	b=hg0jR5i/QbE7bhvcyQfSyIdXTQE8qDDtO56lu/WMIOKH3/Rsl7nhKbVxBUjokb+yfnxgZa
	xx2MFrmnzDbm7ty4nyL3NPGw0JqdOGNI01Qt7ag8G/jQSb2O0DCNB4YgRej4HhC2CQXH6F
	sYuiUbP703iubGCgmuQ7WEE4go79Otw=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-160-jL4o121pPYyrpPbDJgRcLA-1; Thu, 3 Dec 2026 12:07:32 +0000
X-MC-Unique: jL4o121pPYyrpPbDJgRcLA-1
X-Mimecast-MFC-AGG-ID: jL4o121pPYyrpPbDJgRcLA_1796299652
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bba5f21b85so5247675e9.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 04:07:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299651; x=1796904451;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E0urAu7jaUUwfABJ0h57RmnESefbsbVbMoGI2xju5oY=;
        b=o9ff+zws6YMT6NtDkSrYNH/X5NYraYpiVc09SqRZ2qgOgR9Wzish5ewIQTbicEYIer
         i/FWOfaLqVpZAFb+0lqZuQZEBdX7J3BEOLpYdCDzSWveJNdvRAewEYNR6gfnZPYaGLqt
         zX+IVFfeuI8bFbXzvDVKmOITo5l173vRWkrnCs0L6yzyu9dsjRmNZw7nitaOuzUYhL1m
         JA8/xuOI1v59V3bRwIoy/KF4CGM6A0BSnIv8TzPguATr+jyweKPriMxt64KPXcniFlqV
         48x86+HNhaELtv+ii5GjI3bl/dOENlfGcTIPkO/5XBtrAJrl3oftjLBVGpLR/bnqOneW
         wNFg==
X-Forwarded-Encrypted: i=1; AL+hErHub0mbatOdDl5bDi1B8TNdKWtxjtuCM464tVPQ3oX3Nqi00FemDDfMQYZiE3RhlCkduxpXa3ckjA==@kvack.org
X-Gm-Message-State: APuU4Z+vpaG0Wpfs/U5IHl1iobfiTLqpRiU94IUSELGAlndHl24cMBXb
	zJ0nQGrd6LgqwTBytuMyT1K+V6CunIFV3EAXskgkXwthPkZHe0MRdE8xpoJ5En9ggoKw2YK9vpu
	MXtN/BHNcFiHFcP8lSw6WrLm5cu4KycPnGLa3mjJ/xIt3ZsCHGXPi
X-Gm-Gg: AZFdTZftRIOazUN5SNFum6AWIkM/Q9JOhmJEnjRBkNr/ewG5jWbLyqErXnZCGZbJ22Y
	BKGIk0ffdlDAm2xvf8+FFLzGSWPFfA2nMEJ4M9zfe0+njyVKle4ZRy4sQaXwgHEPgfaJGCNs11F
	Nroei0IE1uk8ISlIw2J+0Dzp9d2BYdQtOLNb/P+ECXoga12ZQcReSAGwCJw8VkZTfKJ2rvYD8hP
	EKJe3iJTHUovlIQX7y7ikwooJtRitv8lVBm0vq8Z3JahWG0tLEsA/jtWRDrn0pfKuvazOY5ws+w
	vuTmR/Nd8fsxQIsZblapqYV7fymP1TDYJcHbGavVMJNuvfr4X071c54xpHlzT1Ns1X/SU/OzXtT
	VwWEOUInQF2m9HJA2parYr1fXjyB7uHGfBKQc6PJrXw==
X-Received: by 2002:a05:600c:848d:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bbe198418fmr31646775e9.10.1796299651283;
        Thu, 03 Dec 2026 04:07:31 -0800 (PST)
X-Received: by 2002:a05:600c:848d:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bbe198418fmr31646225e9.10.1796299650665;
        Thu, 03 Dec 2026 04:07:30 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005543esm77457735e9.5.2026.12.03.04.07.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:07:29 -0800 (PST)
Date: Thu, 3 Dec 2026 07:07:27 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Tao Cui <cui.tao@linux.dev>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Mike Christie <michael.christie@oracle.com>,
	Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>,
	virtualization@lists.linux.dev, kvm@vger.kernel.org,
	linux-mm@kvack.org, akpm@linux-foundation.org, cuitao@kylinos.cn
Subject: Re: [PATCH v3] vhost: account the per-device kernel allocations to
 memcg
Message-ID: <20261203070711-mutt-send-email-mst@kernel.org>
References: <20261203120106.2607381-1-cui.tao@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261203120106.2607381-1-cui.tao@linux.dev>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: zhFHXMRJz5I6A3pCoSHOYxu7ymMy-s_tPEjq7xl7wyI_1796299652
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: AB77AC0007
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: b64qyydkrnsm1g7ri7afkknye5njodft
X-Rspam-User:
X-HE-Tag: 1796299654-271430
X-HE-Meta: U2FsdGVkX1+BtDC7qY24t036KcnfS2Ibng8y3OYX2H2daLKqsXFvMNuotOoo6pcTpRbDTC+620GY9bHkPXsUcbhziqfh5bKmn/FGkajGPg7x8GYRgvxhwSXFpPMC1Rv9ACyf+DbR/G7p4fTiHTMrup+6M8FTIbeD7heHRYBlwxhjTubI6XEv5vNBxbymx16dJJv1wp2hOQmBknYHGcdT8yE8nkdvPlj3H+bYOLtJSRpmE3m5Pp0RN7FTl2rE7ef0scrCKiM8g0hOXr2QC7ePS1nNL0sAccodvQuALDkFkLt7bZPjmmr8fw8nZ63+loXALjTyK8KRvL4JQF/UBsOh4C9i02AZ6+CgwoHU0+G0R3mL5lVJkyvKqU0NVex7pMXla1Qxu6isDvVQXkH6OCzFBd26XxtkjOTmdmy1UcoqF6uPPQhc5A+o+Gk/3xINoLmuo930sLaWcCobOlvHZ37LCLpKdxJiKry18bKXOH83wPRoEhfEnPC8L62LrfwOe6Fk2bkmtIGIoPsSHN32pzh4vcP02LrRINYQtmo8WlXBKrCxsEUoAh/agaf6qGZ3hE/SkpCRW4WEUmMZAR2PF3lmBzgsBu+D2IOKxvIipq52TcZ/mjW1Tc9RfQ4a/PopAtar7uXDmLKL6W3HvNtiM+dR1mid9ciGP2Fca/YPHMlOuH5jepdL1FSEpGimwtEh8TyAsFMS1rIuxLzc+9lCV4c8w4Qxsv3R2D7KR7wiid0+rrwbs0vrWIwgHgA2kvZ/py8HIJ3/ki/fY4IKnm79ptU2kXWiIgfLiiqOS/HWztbKg+BRIy0FX+Amp9rgydrhKYFt6DKeZJ5JAGVDDZZA7z9Kep/vvgbSwEbgiKIWjM1EVv9IYEwOzO8qnNXsQTV7jB5FEUszyhUjgetvXaAivFdnXl56pGkgDfVnyJha5e4xezE5nNCBf/LJXnB5xX7hbaeNQPOyApAXv0E+ezEDTS1
 cdqwkOpD
 eqoz1TLN624hRk2VfL2aJlKlNUJzasf0Lb2IYz4fkHXjHUE7CcFkDXtBLlXxeocSfBDLJflx3f3V8/Z3jTgVAOO4b1cvxKqGlEaPEkv17ECkpjMYfJxTftRjmgY+rQrBYZ3+qro04HwJgOImqCj9H9scyAWmV6w1DvjQwqmAqMU7oxPdOVruL9oF7M40RLGrrR0XPZ+yvxkGdmtP6JVH7GzR0oUD0G2KO+RfyOlq8VrN2QrONYrOAEMIEL0s8iBNT4YjYGtBrmcQv9/QBrqjjv51UAL5MuazsYy7ivc4TlKl+cTDQHvF8/cpNOQHKcWtBMHFqkMixCv86XpdP3SqhUOpe3cgY79Ve6TrarUO45UEIt3eqC8t3+cyfS682vgJLvozqSvibF/NFN8FhbEJ8EUXEyJDgXMtu0LXzIiIm+cqlaBwDtWeszuGnpS6vKNBIf8ZOWnd5D9IR56yHPtP4ElWVLL/hyJ0noaD/QnPk7MHr+QNh5kempJCWW5AILJuZ1f0u/YUFtoKB+BboDxiPJOnMGEhO5lVXJrSPnRr4+Zopf5ZJlI1IwO8MUNEpkhoF+PNFe2gcgVJR+P9Oj2+DRw+OegTso+0xKMA5hpFRpbKFXVxUMjIpVx1I5ucRa6A4AvbK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 08:01:06PM +0800, Tao Cui wrote:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> Everything except the worker struct is allocated with plain GFP:
> the per-vq iovec and log arrays at VHOST_SET_OWNER, the memory table
> at VHOST_SET_MEM_TABLE whose size follows the user supplied region
> count, the pending message nodes, the vhost_net/vhost_vsock device
> structs with their fallback to vmalloc, the vhost-scsi device struct
> and its vq arrays at open, the per-vq tag bitmap and command pools
> sized by max_cmds and inline_sg_cnt, the target array at
> VHOST_SCSI_SET_ENDPOINT, the vhost-vdpa device struct and vq array,
> the per-asid allocations, the mapping file, and the GET_CONFIG buffer
> sized by config.len.  The worker has been accounted since the
> vhost_task conversion.
> 
> A container that can open /dev/vhost-net, /dev/vhost-vsock,
> /dev/vhost-scsi or /dev/vhost-vdpa, which device plugins hand out
> with passthrough, holds roughly 150KB of resident kernel memory per
> device after SET_OWNER, and a vhost-scsi device holds a few hundred
> KB more once its per-vq command pools are built.  Charge the rest the
> same way the worker already is.  Per-command allocations in the
> request path, the per-entry IOTLB map nodes, and vhost_iotlb_alloc(),
> which drivers/vdpa also calls, stay uncharged.
> 
> Acked-by: Michael S. Tsirkin <mst@redhat.com>
> Acked-by: Bobby Eshleman <bobbyeshleman@meta.com>
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>


what tree is this against?

error: sha1 information is lacking or useless (drivers/vhost/net.c).



> ---
> Changes in v3:
> - extend the accounting to the vhost-scsi and vhost-vdpa backends,
>   whose allocations follow the same per-device pattern, per Stefano's
>   review on v2
> - rebased on next-20261202; the net/vsock/vhost.c hunks are identical
>   to v2, carrying Michael's and Bobby's acks from the earlier versions
> Link to v2: https://lore.kernel.org/r/20261120054517.526275-1-cui.tao@linux.dev
> 
> Changes in v2:
> - rebased on next-20261118, where the vq->nheads allocation now uses
>   kmalloc_objs(); the flag addition follows the new form.  No
>   functional change.  Carries Michael's Acked-by from v1.
> Link to v1: https://lore.kernel.org/r/20261106131829.3228926-4-cui.tao@linux.dev
> ---
>  drivers/vhost/net.c   | 14 ++++++++------
>  drivers/vhost/scsi.c  | 23 +++++++++++++----------
>  drivers/vhost/vdpa.c  | 14 ++++++++------
>  drivers/vhost/vhost.c | 17 +++++++++++------
>  drivers/vhost/vsock.c |  5 +++--
>  5 files changed, 43 insertions(+), 30 deletions(-)
> 
> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 2adfe3678f76..36f76327610b 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -249,7 +249,7 @@ vhost_net_ubuf_alloc(struct vhost_virtqueue *vq, bool zcopy)
>  	/* No zero copy backend? Nothing to count. */
>  	if (!zcopy)
>  		return NULL;
> -	ubufs = kmalloc_obj(*ubufs);
> +	ubufs = kmalloc_obj(*ubufs, GFP_KERNEL_ACCOUNT);
>  	if (!ubufs)
>  		return ERR_PTR(-ENOMEM);
>  	atomic_set(&ubufs->refcount, 1);
> @@ -302,7 +302,8 @@ static int vhost_net_set_ubuf_info(struct vhost_net *n)
>  		if (!zcopy)
>  			continue;
>  		n->vqs[i].ubuf_info =
> -			kmalloc_objs(*n->vqs[i].ubuf_info, UIO_MAXIOV);
> +			kmalloc_objs(*n->vqs[i].ubuf_info, UIO_MAXIOV,
> +				     GFP_KERNEL_ACCOUNT);
>  		if  (!n->vqs[i].ubuf_info)
>  			goto err;
>  	}
> @@ -1340,17 +1341,18 @@ static int vhost_net_open(struct inode *inode, struct file *f)
>  	struct xdp_buff *xdp;
>  	int i;
>  
> -	n = kvmalloc_obj(*n, GFP_KERNEL | __GFP_RETRY_MAYFAIL);
> +	n = kvmalloc_obj(*n, GFP_KERNEL | __GFP_RETRY_MAYFAIL |
> +			 __GFP_ACCOUNT);
>  	if (!n)
>  		return -ENOMEM;
> -	vqs = kmalloc_objs(*vqs, VHOST_NET_VQ_MAX);
> +	vqs = kmalloc_objs(*vqs, VHOST_NET_VQ_MAX, GFP_KERNEL_ACCOUNT);
>  	if (!vqs) {
>  		kvfree(n);
>  		return -ENOMEM;
>  	}
>  
>  	queue = kmalloc_array(VHOST_NET_BATCH, sizeof(void *),
> -			      GFP_KERNEL);
> +			      GFP_KERNEL_ACCOUNT);
>  	if (!queue) {
>  		kfree(vqs);
>  		kvfree(n);
> @@ -1358,7 +1360,7 @@ static int vhost_net_open(struct inode *inode, struct file *f)
>  	}
>  	n->vqs[VHOST_NET_VQ_RX].rxq.queue = queue;
>  
> -	xdp = kmalloc_objs(*xdp, VHOST_NET_BATCH);
> +	xdp = kmalloc_objs(*xdp, VHOST_NET_BATCH, GFP_KERNEL_ACCOUNT);
>  	if (!xdp) {
>  		kfree(vqs);
>  		kvfree(n);
> diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
> index 8beeff06a7a7..ca1bbb95f4a5 100644
> --- a/drivers/vhost/scsi.c
> +++ b/drivers/vhost/scsi.c
> @@ -2020,18 +2020,19 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_virtqueue *vq, int max_cmds)
>  	if (svq->scsi_cmds)
>  		return 0;
>  
> -	if (sbitmap_init_node(&svq->scsi_tags, max_cmds, -1, GFP_KERNEL,
> +	if (sbitmap_init_node(&svq->scsi_tags, max_cmds, -1, GFP_KERNEL_ACCOUNT,
>  			      NUMA_NO_NODE, false, true))
>  		return -ENOMEM;
>  	svq->max_cmds = max_cmds;
>  
> -	svq->scsi_cmds = kzalloc_objs(*tv_cmd, max_cmds);
> +	svq->scsi_cmds = kzalloc_objs(*tv_cmd, max_cmds, GFP_KERNEL_ACCOUNT);
>  	if (!svq->scsi_cmds) {
>  		sbitmap_free(&svq->scsi_tags);
>  		return -ENOMEM;
>  	}
>  
> -	svq->upages = kzalloc_objs(struct page *, VHOST_SCSI_PREALLOC_UPAGES);
> +	svq->upages = kzalloc_objs(struct page *, VHOST_SCSI_PREALLOC_UPAGES,
> +				   GFP_KERNEL_ACCOUNT);
>  	if (!svq->upages)
>  		goto out;
>  
> @@ -2040,7 +2041,8 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_virtqueue *vq, int max_cmds)
>  
>  		if (vs->inline_sg_cnt) {
>  			tv_cmd->sgl = kzalloc_objs(struct scatterlist,
> -						   vs->inline_sg_cnt);
> +						   vs->inline_sg_cnt,
> +						   GFP_KERNEL_ACCOUNT);
>  			if (!tv_cmd->sgl) {
>  				pr_err("Unable to allocate tv_cmd->sgl\n");
>  				goto out;
> @@ -2050,7 +2052,8 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_virtqueue *vq, int max_cmds)
>  		if (vhost_has_feature(vq, VIRTIO_SCSI_F_T10_PI) &&
>  		    vs->inline_sg_cnt) {
>  			tv_cmd->prot_sgl = kzalloc_objs(struct scatterlist,
> -							vs->inline_sg_cnt);
> +							vs->inline_sg_cnt,
> +							GFP_KERNEL_ACCOUNT);
>  			if (!tv_cmd->prot_sgl) {
>  				pr_err("Unable to allocate tv_cmd->prot_sgl\n");
>  				goto out;
> @@ -2101,7 +2104,7 @@ vhost_scsi_set_endpoint(struct vhost_scsi *vs,
>  	}
>  
>  	len = sizeof(vs_tpg[0]) * VHOST_SCSI_MAX_TARGET;
> -	vs_tpg = kzalloc(len, GFP_KERNEL);
> +	vs_tpg = kzalloc(len, GFP_KERNEL_ACCOUNT);
>  	if (!vs_tpg) {
>  		ret = -ENOMEM;
>  		goto out;
> @@ -2380,7 +2383,7 @@ static int vhost_scsi_open(struct inode *inode, struct file *f)
>  	struct vhost_virtqueue **vqs;
>  	int r = -ENOMEM, i, nvqs;
>  
> -	vs = kvzalloc_obj(*vs);
> +	vs = kvzalloc_obj(*vs, GFP_KERNEL_ACCOUNT);
>  	if (!vs)
>  		goto err_vs;
>  	vs->inline_sg_cnt = vhost_scsi_inline_sg_cnt;
> @@ -2389,15 +2392,15 @@ static int vhost_scsi_open(struct inode *inode, struct file *f)
>  	nvqs += VHOST_SCSI_VQ_IO;
>  
>  	vs->old_inflight = kmalloc_objs(*vs->old_inflight, nvqs,
> -					GFP_KERNEL | __GFP_ZERO);
> +					GFP_KERNEL_ACCOUNT | __GFP_ZERO);
>  	if (!vs->old_inflight)
>  		goto err_inflight;
>  
> -	vs->vqs = kvzalloc_objs(*vs->vqs, nvqs);
> +	vs->vqs = kvzalloc_objs(*vs->vqs, nvqs, GFP_KERNEL_ACCOUNT);
>  	if (!vs->vqs)
>  		goto err_vqs;
>  
> -	vqs = kmalloc_objs(*vqs, nvqs);
> +	vqs = kmalloc_objs(*vqs, nvqs, GFP_KERNEL_ACCOUNT);
>  	if (!vqs)
>  		goto err_local_vqs;
>  
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index c729efd108d0..9a5bd454fe7b 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -120,7 +120,7 @@ static struct vhost_vdpa_as *vhost_vdpa_alloc_as(struct vhost_vdpa *v, u32 asid)
>  	if (max_iotlb_entries <= 0)
>  		return NULL;
>  
> -	as = kmalloc_obj(*as);
> +	as = kmalloc_obj(*as, GFP_KERNEL_ACCOUNT);
>  	if (!as)
>  		return NULL;
>  
> @@ -385,7 +385,7 @@ static long vhost_vdpa_get_config(struct vhost_vdpa *v,
>  		return -EFAULT;
>  	if (vhost_vdpa_config_validate(v, &config))
>  		return -EINVAL;
> -	buf = kvzalloc(config.len, GFP_KERNEL);
> +	buf = kvzalloc(config.len, GFP_KERNEL_ACCOUNT);
>  	if (!buf)
>  		return -ENOMEM;
>  
> @@ -1159,7 +1159,7 @@ static int vhost_vdpa_va_map(struct vhost_vdpa *v,
>  			!(vma->vm_flags & (VM_IO | VM_PFNMAP))))
>  			goto next;
>  
> -		map_file = kzalloc_obj(*map_file);
> +		map_file = kzalloc_obj(*map_file, GFP_KERNEL_ACCOUNT);
>  		if (!map_file) {
>  			ret = -ENOMEM;
>  			break;
> @@ -1521,7 +1521,7 @@ static int vhost_vdpa_open(struct inode *inode, struct file *filep)
>  	if (r)
>  		goto err;
>  
> -	vqs = kmalloc_objs(*vqs, nvqs);
> +	vqs = kmalloc_objs(*vqs, nvqs, GFP_KERNEL_ACCOUNT);
>  	if (!vqs) {
>  		r = -ENOMEM;
>  		goto err;
> @@ -1689,7 +1689,8 @@ static int vhost_vdpa_probe(struct vdpa_device *vdpa)
>  	    (vdpa->ngroups > 1 || vdpa->nas > 1))
>  		return -EOPNOTSUPP;
>  
> -	v = kzalloc_obj(*v, GFP_KERNEL | __GFP_RETRY_MAYFAIL);
> +	v = kzalloc_obj(*v, GFP_KERNEL | __GFP_RETRY_MAYFAIL |
> +			__GFP_ACCOUNT);
>  	if (!v)
>  		return -ENOMEM;
>  
> @@ -1711,7 +1712,8 @@ static int vhost_vdpa_probe(struct vdpa_device *vdpa)
>  	v->dev.release = vhost_vdpa_release_dev;
>  	v->dev.parent = &vdpa->dev;
>  	v->dev.devt = MKDEV(MAJOR(vhost_vdpa_major), minor);
> -	v->vqs = kmalloc_objs(struct vhost_virtqueue, v->nvqs);
> +	v->vqs = kmalloc_objs(struct vhost_virtqueue, v->nvqs,
> +			      GFP_KERNEL_ACCOUNT);
>  	if (!v->vqs) {
>  		r = -ENOMEM;
>  		goto err;
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index 2d0238aacc6a..f62ff9e5aa24 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -526,10 +526,14 @@ static long vhost_dev_alloc_iovecs(struct vhost_dev *dev)
>  
>  	for (i = 0; i < dev->nvqs; ++i) {
>  		vq = dev->vqs[i];
> -		vq->indirect = kmalloc_objs(*vq->indirect, UIO_MAXIOV);
> -		vq->log = kmalloc_objs(*vq->log, dev->iov_limit);
> -		vq->heads = kmalloc_objs(*vq->heads, dev->iov_limit);
> -		vq->nheads = kmalloc_objs(*vq->nheads, dev->iov_limit);
> +		vq->indirect = kmalloc_objs(*vq->indirect, UIO_MAXIOV,
> +					    GFP_KERNEL_ACCOUNT);
> +		vq->log = kmalloc_objs(*vq->log, dev->iov_limit,
> +				       GFP_KERNEL_ACCOUNT);
> +		vq->heads = kmalloc_objs(*vq->heads, dev->iov_limit,
> +					 GFP_KERNEL_ACCOUNT);
> +		vq->nheads = kmalloc_objs(*vq->nheads, dev->iov_limit,
> +					  GFP_KERNEL_ACCOUNT);
>  		if (!vq->indirect || !vq->log || !vq->heads || !vq->nheads)
>  			goto err_nomem;
>  	}
> @@ -2052,7 +2056,8 @@ static long vhost_set_memory(struct vhost_dev *d, struct vhost_memory __user *m)
>  		return -E2BIG;
>  	if (max_iotlb_entries <= 0)
>  		return -EINVAL;
> -	newmem = kvzalloc_flex(*newmem, regions, mem.nregions);
> +	newmem = kvzalloc_flex(*newmem, regions, mem.nregions,
> +			       GFP_KERNEL_ACCOUNT);
>  	if (!newmem)
>  		return -ENOMEM;
>  
> @@ -3414,7 +3419,7 @@ EXPORT_SYMBOL_GPL(vhost_disable_notify);
>  struct vhost_msg_node *vhost_new_msg(struct vhost_virtqueue *vq, int type)
>  {
>  	/* Make sure all padding within the structure is initialized. */
> -	struct vhost_msg_node *node = kzalloc_obj(*node);
> +	struct vhost_msg_node *node = kzalloc_obj(*node, GFP_KERNEL_ACCOUNT);
>  	if (!node)
>  		return NULL;
>  
> diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
> index 03a3b833640d..b31262a2b11f 100644
> --- a/drivers/vhost/vsock.c
> +++ b/drivers/vhost/vsock.c
> @@ -719,11 +719,12 @@ static int vhost_vsock_dev_open(struct inode *inode, struct file *file)
>  	/* This struct is large and allocation could fail, fall back to vmalloc
>  	 * if there is no other way.
>  	 */
> -	vsock = kvmalloc_obj(*vsock, GFP_KERNEL | __GFP_RETRY_MAYFAIL);
> +	vsock = kvmalloc_obj(*vsock, GFP_KERNEL | __GFP_RETRY_MAYFAIL |
> +			     __GFP_ACCOUNT);
>  	if (!vsock)
>  		return -ENOMEM;
>  
> -	vqs = kmalloc_objs(*vqs, ARRAY_SIZE(vsock->vqs));
> +	vqs = kmalloc_objs(*vqs, ARRAY_SIZE(vsock->vqs), GFP_KERNEL_ACCOUNT);
>  	if (!vqs) {
>  		ret = -ENOMEM;
>  		goto out;

