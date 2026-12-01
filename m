Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8205D606A32A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 10:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ma3/O+9R
Received: by kanga.kvack.org (Postfix)
	id 4AAED6B05B4; Tue,  1 Dec 2026 05:56:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 45CC86B05B7; Tue,  1 Dec 2026 05:56:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 34B4D6B05BA; Tue,  1 Dec 2026 05:56:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0B86D6B05B4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:56:20 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 963C5A8AE8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:56:19 +0000 (UTC)
X-FDA: 85495110078.19.77B769A
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf18.hostedemail.com (Postfix) with ESMTP id 2E7F71C000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:56:17 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="Ma3/O+9R";
	spf=pass (imf18.hostedemail.com: domain of sgarzare@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=sgarzare@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796122577;
	b=TzqSjIeu9SZqBR6WxuUMjtcwhS4XDDV9HnJEjNQx3ZZz/X9qFtIf9yjPTkK0eGYkoThwt7
	d9Fk/GPkT6LHws/iJghbcFO8JS37QWBuWi4sfjWMCE0zxYPOmfAH2khLSAGfq8m4pGb3hX
	05XqmJEu8vyOvTTdnglig+FHjkmWOZw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796122577;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H126plEZ+WVpkORqJdgLwK1E0LMbBg2gJqshDmKlmVI=;
	b=x4KPtxiNDopB51aGqcchv315BRjRwone9b3IbUajIj7IP32YchpNRiIpU7EHBJQovpnEgN
	ZMJyOOQZEoNhq5U+cUIwYG87m3piJkz2htirWyqKPXJ43J6ITIipxj61GpvkfBx7EAZ5OV
	na7KlZ4BbQB7I8bfiMUhbXONaeGpu4Y=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="Ma3/O+9R";
	spf=pass (imf18.hostedemail.com: domain of sgarzare@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=sgarzare@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796122576;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=H126plEZ+WVpkORqJdgLwK1E0LMbBg2gJqshDmKlmVI=;
	b=Ma3/O+9Rmfz4WFLJIdQjmy0lJ+j8XY6GnTzIULrF1PRGZO9ylMK6ZW9tcpBZU3zw8rD5GC
	c4YQeyVXxn8Bk9LD80cc8WKAwLMtuWcC6m8pqzWcR5MkH6upZi0RcRNDiQMj+UT936YPEC
	D6AdkBXLsbd5BO5QQtpjruS+YFUPdUg=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-523-fcty71-HPs2Yz_SLqYNmeA-1; Tue, 1 Dec 2026 10:56:14 +0000
X-MC-Unique: fcty71-HPs2Yz_SLqYNmeA-1
X-Mimecast-MFC-AGG-ID: fcty71-HPs2Yz_SLqYNmeA_1796122574
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bbc325f62cso10620225e9.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 02:56:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122573; x=1796727373;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H126plEZ+WVpkORqJdgLwK1E0LMbBg2gJqshDmKlmVI=;
        b=qRXolgvhFw9e06j4JkAmXuG8eHo/heI/IcfTyTc1/7tC+B7k2yo44SLNXNIbQY4nII
         CU7JdHN/V9MXGSICBHEvFuClcPGWiXoAIIin+Jp6dwXUwWSFMARYtFjhuFxb/xzyTli+
         bWX3rRIyCu/F8OApj1GVbP5jrTOZ8QYHvJDMBFQiHw2n/3EZ+pwX9Oub8a6lTSR6zs0d
         EeGyFNO9u5Ldwpk1U7s1BjUlCumh9ZzNpuCw8ptuCHIsyZ5qMGundaVc83BJPu9GZfpj
         2C7hMyokATnS3YYf0L0AavtOdAH4X9uK3UJ6I2K7FzMUFDh6ROtV45lMwAi+cgBUjOUc
         dpYA==
X-Forwarded-Encrypted: i=1; AL+hErHLJGN3Ykv48XnsXQzanweURbiZLE3jV/oaI59EIQN4ewmQ6+6dB3kGJ6U08Lkltqpdrs6lrmT63Q==@kvack.org
X-Gm-Message-State: APuU4Z/AIAtO8kJr9tAPl+mwUI+6R2HtFTpGjLj6SU5r8kGcHJCMGjuO
	6oNoMBKpoj9ahqBdqztVEoMFswxccywvoTn3QgMbZa0NIJXfgaFT0IKKN+SaC7Ce6y/BFTvsds6
	R6ViRFeuAI2NurhCVWu58Ac/b6QBAIrg2wWPGzw+jmVpS//EhJu/b
X-Gm-Gg: AZFdTZfK0J87k8KBVfhPS4zNetHnosW048cMmw+xKO40DWw0yMWV/4B4Qrf2u1Wbold
	ZJ7Vx2A6GjKIutck0rOO7bZpsf9i0NV83WYrmTIXhC0Ae0zOejUroTCRlK8JzIAn/c/FQZSSSg1
	GFqFJKA4x+5sSIeWW06Bl588aSaGDrVGoc0YCTGCxgYZjNhrzz0qtgB/BXaQzTuhY/RjlY8fW4O
	TQhuwbl5yd6mCvkw/y7ocx42bQ7/xfNPqGLuwGaoH+0tuobkQ/VvahijneF3kQukxm4pY4lwhVy
	U9sT8PZA9rewLw03db9DoVDEGWMD2aJFmUG+CaLG59fGkDBc7aIxqy/YC7dYkraZ24lVMX3TXh5
	NBQUTtIwBi6icbhzbd2YVxvwf9ytgiLMzVQs+vTi+p8CXcuul/niu3SyBUF2MmJSQnuqypGSiYE
	7+y072f9HbzXq0Xw==
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bb8882358dmr725149675e9.31.1796122573425;
        Tue, 01 Dec 2026 02:56:13 -0800 (PST)
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bb8882358dmr725149235e9.31.1796122572901;
        Tue, 01 Dec 2026 02:56:12 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm525495585e9.3.2026.12.01.02.56.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:56:11 -0800 (PST)
Date: Tue, 1 Dec 2026 11:56:05 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Tao Cui <cui.tao@linux.dev>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>, virtualization@lists.linux.dev, kvm@vger.kernel.org, 
	linux-mm@kvack.org, akpm@linux-foundation.org, cuitao@kylinos.cn
Subject: Re: [PATCH v2] vhost: account the per-device kernel allocations to
 memcg
Message-ID: <aw6nar3Mkcnce6rj@sgarzare-redhat>
References: <20261120054517.526275-1-cui.tao@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261120054517.526275-1-cui.tao@linux.dev>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: GU6AJc1x9pP-A6DOFAwP_SyBiVwQUMV0EAJJZLqP1w0_1796122574
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 2E7F71C000A
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: hra8ok4uyjd7gidgwyi6qtahgfhtx3xs
X-HE-Tag: 1796122576-757023
X-HE-Meta: U2FsdGVkX18v3Re2Gm4UaE88OTBErMWkTDlG5C2tENoMrREjsIk8uD2Fz2NiOcSlvB8uJ5YiVJlPmm4iLEBC7ehgUqZElmgmS3bq9YGYvJzZLBF6nKMZFwU273tGL7mE+hw2Z93s3SurgrCNo6kLDzOyARJS3ApD8q+PS5QlUfzYYj1xNsVrjMJSdREIFer7zZCgT2ZNn+PKTWVleQ0U+LBY3aer41Rg4+xN8SGdlynCx79zTRaLFOGng6W7xcXDtfIPBdQfLENvweCujfXw48sGWo9doB6e77Xr/UluVZWfxgL5Jhax7P41g9V/E8f6g8NUMKEY4Jt+2ABGbCOol8eaiwhL37fgdqoi3jSsB/O6nJElJbitgWxKS2/mkzCkYOEIT0YP64j1SNzuJ4NgNI77SQJcdNlOlOvEHcIcLXy08r/ZlHJNSJCz7qY9z0s4AZm2olkQ69bnY2pEj2puIzYqw1oFv2AHZ4ZvnFGLQNYwm7cYcwhdxal1r69q/c+sWNPcwmhrHUSEb/c7tZxWY1ggVAmzJcNzQAuxnVADMA5ig2rmd7+0hx+cROe+JQnUuwCo5pkrxqPuzKsq9T6h4dypNF1QeuymcwSJ1cbR/m7uksTfz6y1x8W6XI/Rc72qHZEg/n0OJVyNbaTo4ZPxlRvpaiuPYV7KwM2qdQjOzWbdSCVhzspNnJAeMPZnnE1jkIhocoaVIZIb0gGI50jt+qtngHkXOnheo2ibP2Qrc/pz/tVAlrU43JOFyz2g+cQPaXq6dw2pVvbyQXPLHyIAQb8Cvh6DRpMuWCbHhbJLnsJDEdXkFXHYbJiA4XHnMf/KIrbGUihDa5WJQhP2XtDU+dI6C9b/NyCs5chMsaxccvg4py/3/lK8t5G1swiutfoCxcfUr5tcjvcS8aMwmK0o6t/7JQCNBoYZaAzF3HD3lYE9BR7CHv0KCmOXsrliSO5Pn5LVkLKSTk1Tb5VKm5X
 u6xOB4yR
 U+UrJZ4M0ltjkM4Caf6P6RHcGxmJ84PTMKd/cO8e6+swkY4J1SwyIsXcwuO24WtvvDeEC55ALNh/Bb1VEVwEhpxRpm3KsVnlGWEMMcKzJ/L+CWkDz5boNvQSt5Vngx4tsCe1azwtHf4+8tIWvfkUstPI5Qe6ZULqJuF/wKdTgxX6DI/XvfXGKsLfRpHoMDrjjuzRNjWfKLolJrCdU1TxYMgijXiXdxAaAHqg+blnssv8TQU3FRStmlz8A967BveBuURpGgzZpl5sCyEtMYR3s+8BRdPdiokN1SVBnWkRf4ATKTbNZiPoJYodJ86PRqhGFrH+32XflQq9HXv6MzFVjFV/+EWsDczooIl9q2oVZG6f7DhqlSgowwN3EalJiUgRKihJZXaQGUfFPl81SFDDxJ4uCibCO3/g/KzLY2YGh4CNiY/YfzEGlubUnNdQKNKpk13/2m+r16lRKkafTNQAJ4RtiZ1jTr7Lrt65luRigshcGhp21GOrtSKeCsCzSMUoGFb37H/G/bVg5rH1aPTBPMcBNVvwYmlEG0cb+nTXUeDR6rKw8RRL+6vh2/twJbMInAdbHGBuPTcMYX9BUjdvC6CeuNFuOCM2mizAI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 01:45:17PM +0800, Tao Cui wrote:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> Everything except the worker struct is allocated with plain GFP_KERNEL:
> the per-vq iovec and log arrays at VHOST_SET_OWNER, the memory table at
> VHOST_SET_MEM_TABLE whose size follows the user supplied region count,
> the pending message nodes, and the vhost_net/vhost_vsock device structs
> with their fallback to vmalloc.  The worker has been accounted since the
> vhost_task conversion.
> 
> A container that can open /dev/vhost-net or /dev/vhost-vsock, which

Why not including also vhost-scsi and vhost-vdpa in this patch/series?

Thanks,
Stefano

> device plugins hand out with passthrough, holds roughly 150KB of
> resident kernel memory per device after SET_OWNER.  Charge the rest the
> same way the worker already is.
> 
> Acked-by: Michael S. Tsirkin <mst@redhat.com>
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>
> ---
> Changes in v2:
> - rebased on next-20261118, where the vq->nheads allocation now uses
>   kmalloc_objs(); the flag addition follows the new form.  No
>   functional change.  Carries Michael's Acked-by from v1.
> Link to v1: https://lore.kernel.org/r/20261106131829.3228926-4-cui.tao@linux.dev
> 
>  drivers/vhost/net.c   | 14 ++++++++------
>  drivers/vhost/vhost.c | 17 +++++++++++------
>  drivers/vhost/vsock.c |  5 +++--
>  3 files changed, 22 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 435d8ed3851f..390858056d20 100644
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
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index dc973287567c..e8f9dce52aa7 100644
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
> @@ -3407,7 +3412,7 @@ EXPORT_SYMBOL_GPL(vhost_disable_notify);
>  struct vhost_msg_node *vhost_new_msg(struct vhost_virtqueue *vq, int type)
>  {
>  	/* Make sure all padding within the structure is initialized. */
> -	struct vhost_msg_node *node = kzalloc_obj(*node);
> +	struct vhost_msg_node *node = kzalloc_obj(*node, GFP_KERNEL_ACCOUNT);
>  	if (!node)
>  		return NULL;
>  
> diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
> index 88a310390eb0..2fa205967f8a 100644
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
> -- 
> 2.53.0
> 

