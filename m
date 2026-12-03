Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFE28606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eJh2f/eY
Received: by kanga.kvack.org (Postfix)
	id AE8C86B05B2; Thu,  3 Dec 2026 07:40:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A994C6B05BC; Thu,  3 Dec 2026 07:40:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 988416B05C3; Thu,  3 Dec 2026 07:40:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 610096B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:40:15 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id DFBBC80639
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:40:14 +0000 (UTC)
X-FDA: 85502629548.26.5D52967
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf27.hostedemail.com (Postfix) with ESMTP id 74C8240014
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:40:12 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="eJh2f/eY";
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf27.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796301612;
	b=rldVNLdmx5PH6e+WzGJyUk2fxnXu5i0n2xmy7Ssgfcbgz9DCQcfO7puom/E5I+ac1bKUm/
	c3AQxXFNYYGpy5gBqlJ8qaihgpynZ2IOqzyh9a+aoVJV1dwEpb/ntwaQm50fnanCLyuJdQ
	DEWtdWQ7wDznfvuMdI66l2m6Qet/0gM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796301612;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IFxVA/YpOuWSo4g5LGWQRM5KyU08n6Bhzp0KI9puhjk=;
	b=44gfUkAgQ0nYSbA1fAQadYNqDweBPIlfy4RgeHR0NPI8GlpSm+JwC2u2vc/kHBYfdg+4Rf
	Ujcf1AZY3It7v/skh3tdCdWlv3nZWS6wPnFn2BGienmqinA9auyezgqHl0MZBvIgRRSjO8
	fnXHMwG1f+cj2+MxNeZlw4OaCKYrvI0=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="eJh2f/eY";
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf27.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796301612;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IFxVA/YpOuWSo4g5LGWQRM5KyU08n6Bhzp0KI9puhjk=;
	b=eJh2f/eYh3xOODvSWI1wZId5zAL3mf2uKAfACd2k9UbuNWevZkgK0tUxJDkbJLajlSoHW3
	Hncv6imMZ0yYZZmivKWhfjE4GNHEUo87FJCesuvYmO1ReREb8aCcoMz5aPzc3J8WsluIU1
	wh6Brp5/cl23X+iyw8jpCVJV1un9DmA=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-152-N814hN2oP6ep-IaBH1NcHA-1; Thu, 3 Dec 2026 12:40:10 +0000
X-MC-Unique: N814hN2oP6ep-IaBH1NcHA-1
X-Mimecast-MFC-AGG-ID: N814hN2oP6ep-IaBH1NcHA_1796301609
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4cdb04d7ecaso1098004f8f.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 04:40:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301609; x=1796906409;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IFxVA/YpOuWSo4g5LGWQRM5KyU08n6Bhzp0KI9puhjk=;
        b=1IGLHM29PeLetOI9ojam8AOH4yQRIfXD9omvPbrrj4f9/D7kr6jzBAG5lxguasoKLP
         /Q32FZMJFffiUWgT3H88KQDdp0Er1jwP9kkvKYwfyafzYnNFqNe2pYQJaGnGRM8xa10I
         K4y6UpN6QK65HXUjLsuGa8Lb8XyyEE0hXOSCgov5MNdIHcy533P/67v9p5O1l1tFUeHX
         g/pWYcLLm9T/y8rTEGkVycu2a3AXuGppDrZLhTyJfSfV/AsDE0Bnhhw4m/jbx9UIVRVL
         d/hryqqxK417BP5Tqqtk76mvCZyPMjSDHjYbTE61YSiBsGFXRYiFbVx5fYL6YqXyxJB9
         q8Pg==
X-Forwarded-Encrypted: i=1; AL+hErG/Dbha5LlCkfIpUjTo/4cADujnrSRs2N3h9NA+oviebdY3bDzaUDaor0gsTgOboZGgpD7mkZv+bA==@kvack.org
X-Gm-Message-State: APuU4Z/q/avNHV+Y6U94TCjHNjds4ib1q+86CtRhF1BD9bykNZUmTeMd
	G+Ttasyy//802k0i6aM0rG82BWYRnucysTvQAnNnzy8+meZJ/oMlFeD3NXEO5qx3CmO6FycgkfT
	w9ZDrv+xfIJmKKUkGZvcGL4UrTJQSUImofIhuttYIehWMYnacIRN4
X-Gm-Gg: AZFdTZejsHGtM8Lmq8GEKhPO++KoDw40PrJnAYhZbFTjY7eMIwsKPbfrLU8PxZHWT95
	q/UZtYxkND6n1h0ItP7rRpvNYdipTnTxOwkRbS/o0SWR8KIj1W3WAZK/oL9qdcGUa+Gop0dwVGQ
	KkSMCNGMUmLSspu7L7sj5lPyyEWGMjBcuXyZQRpR2ykeuFR85/JDOCEaylc1wMDkIrscabqz/yY
	3thRujWdfcYlBl8DScoKwE4O7URCIs5fH1MItkBLQ2IV0lMW36VEjYYmSoMOeF1N3XNNcl7uARK
	yBgu/yCdHl1s6xzmTK9vmcE+hbn42F9xR+oGuS08sH1zjjOc1BaF5W08RFru1dtivLKGfh0gMc4
	+/SQcDHKDmixJUsW5u4EIE2kJCJsIkuj9gC1eZ/XmlQ==
X-Received: by 2002:a05:6000:41d2:b0:48b:1296:52ec with SMTP id ffacd0b85a97d-4abb0c5d65amr80698385f8f.18.1796301608443;
        Thu, 03 Dec 2026 04:40:08 -0800 (PST)
X-Received: by 2002:a05:6000:41d2:b0:48b:1296:52ec with SMTP id ffacd0b85a97d-4abb0c5d65amr80698217f8f.18.1796301606969;
        Thu, 03 Dec 2026 04:40:06 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm85782395f8f.58.2026.12.03.04.40.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:40:06 -0800 (PST)
Date: Thu, 3 Dec 2026 07:40:03 -0500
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
Message-ID: <20261203073849-mutt-send-email-mst@kernel.org>
References: <20261203120106.2607381-1-cui.tao@linux.dev>
 <20261203070711-mutt-send-email-mst@kernel.org>
 <c5a50143-912f-4555-a002-b37651a4ff81@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <c5a50143-912f-4555-a002-b37651a4ff81@linux.dev>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: a3ZkM4K_ftKNgoBUqZ-Cpt5iL51NuBccumn9vKaW-as_1796301609
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Stat-Signature: petjmxr9nrxw3yjhosdd33yxsniehu56
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 74C8240014
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796301612-767345
X-HE-Meta: U2FsdGVkX19pz1RJiDX1tCbEdaI6oD9riNGtur9MJIHuAHbehWI6y1G+rTF7g0yM7QeuJl7MTzzX7ltvccplkC7wdaFQw4HvAOTkyeGK9dIojAu971bAkxLxpx4IztFWY1KMPvXkGDd6QPhAMJnjYXwO4Ba88wWqHM92QIG0ZrtfQqkmfL7oyyYFttb4Xwtqm3de9k8uOYIQYe1xztuVun8wzZQ3RTiZjO8lH5DZ/B5ZXbKjdD8HSIW8UIC97ZYfZ7AWlxb438eiGdPlqObBmqjDVwNNq9rtM4GwGLjzZ5AG1ammfjpjtUf/GSf34vjrG7Bj7rFqPMDkQyXRU7aPCUCFUNJeXZYkAsj5mKtyEwFcoY0PqU8dOiwho67r5/77C4oIpftN3PwVZYnVxhFWZefQZ1TLSQZrUyWSb490qiFwXP6GzGk0paSu0Bzow2e7V9j84vbtcXAtVw3cYnAlzje/26INaQhbxFeRn48p5IJlGSGn836O3hCcKemOW2rbyM5i+YzMbMp6tBQRJ+YEFxFHdaAnMPWVFr98CMaDZE34cenA4ZhWhv+QdXdXXOaGE4CpJl1WFs8Zy+puRwmkPR012BS2hEZP2R5/1kdjvU2/ZYVlfP84fKScl7CqT+KqQphLK3v6GItcjymoofl7fiBwh9F2LB4sFNSXTsij8xEwUloR5MABo+uMew5nUjCG9yt5uZCdXg6rU6nJSWKMsnjOrKxPfXwoIJLJpgozAEIK5u3itavIjGuOOWKADM2ijL6mp+tU2+iTbEhRb+1ip0JnQcG0MGHjOmGDo+ighy5kyCMLpcpGxkVMAU0bz9mJ1wsfpfM47WLG12i9VayBZI6cUk+nOk1oA+CuDdAcr00NmQL/cz0UgCyoFBDGxEVM/kKGH5xVINYoYxTMI9UBR1PbWo2inT6u0YQsZSEEdIC1rpK4DHeznMbOLVn2oeP9XxLnSDMF8hxM8owfgYf
 My4Gms+W
 yPwVT2lMD/vcaA2n+omb9nTQMTttjapxhmrAib/W9JWdf0RjOcTcRgyzV68FPbkS3B9xV5GDDLQgxDJAt6mGAVEdjtBgWLtz267uJFVo6qocXK3usPhQ827cwSzs4CiJkcnloR8uF8hWfLUkTto/IF8NXUjYQK9zngVi2qFDGlqq9hrvRdq/ZuZLuqure3pdbDTc/FF5mwOo/NTM6vfcHbL8GGg1wR0FiRwtMDnXFq9RF3GGa6tyTCRqiIW16z0YfmIxMYeCgxll63+X1riOJNZyPamreCGLSLkGap5ACbG+cBefskR9xsl7Z2Scwv2mYGrodPeur2klkaQb98C5W+tzPjCaMd3ygINw+sQbOq00Cab1cWKi87llB10M6aXDZNT57pKTt2LYvQBHwSqRa6g7laVvVKzPXCbCVAE0IeCDXhvGjnXSD7ib+lE+NertOiHGJFUyymOPGNIveUH1bxqt5GBjMtbh4VwKGpI/rEUHeo7cXR4KsUZtCca/pd6s6XIsh6KyMOFW74NQ3iZJN/mYn+MmL4X46eYtl3ohAIXNAheiMwCt5cIcdgvSGbBLThlv7cCoG0dTEhLZbm/f2BtBlLPyU+JLNaCi3UVQSQmsrUAweY2P6qsVcjxqJlz7aCzgGQGnfrFqMX7L2uLvFCeUrzg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 08:34:04PM +0800, Tao Cui wrote:
> Hello, Michael
> 
> 在 2026/12/3 20:07, Michael S. Tsirkin 写道:
> > On Thu, Dec 03, 2026 at 08:01:06PM +0800, Tao Cui wrote:
> >> From: Tao Cui <cuitao@kylinos.cn>
> >>
> >> Everything except the worker struct is allocated with plain GFP:
> >> the per-vq iovec and log arrays at VHOST_SET_OWNER, the memory table
> >> at VHOST_SET_MEM_TABLE whose size follows the user supplied region
> >> count, the pending message nodes, the vhost_net/vhost_vsock device
> >> structs with their fallback to vmalloc, the vhost-scsi device struct
> >> and its vq arrays at open, the per-vq tag bitmap and command pools
> >> sized by max_cmds and inline_sg_cnt, the target array at
> >> VHOST_SCSI_SET_ENDPOINT, the vhost-vdpa device struct and vq array,
> >> the per-asid allocations, the mapping file, and the GET_CONFIG buffer
> >> sized by config.len.  The worker has been accounted since the
> >> vhost_task conversion.
> >>
> >> A container that can open /dev/vhost-net, /dev/vhost-vsock,
> >> /dev/vhost-scsi or /dev/vhost-vdpa, which device plugins hand out
> >> with passthrough, holds roughly 150KB of resident kernel memory per
> >> device after SET_OWNER, and a vhost-scsi device holds a few hundred
> >> KB more once its per-vq command pools are built.  Charge the rest the
> >> same way the worker already is.  Per-command allocations in the
> >> request path, the per-entry IOTLB map nodes, and vhost_iotlb_alloc(),
> >> which drivers/vdpa also calls, stay uncharged.
> >>
> >> Acked-by: Michael S. Tsirkin <mst@redhat.com>
> >> Acked-by: Bobby Eshleman <bobbyeshleman@meta.com>
> >> Signed-off-by: Tao Cui <cuitao@kylinos.cn>
> > 
> > 
> > what tree is this against?
> > 
> > error: sha1 information is lacking or useless (drivers/vhost/net.c).
> > 
> next-20261202, it's under the --- in the changelog, easy to miss,
> sorry.
> 
> Both sides have moved since then: your tree got the used-ring batch
> revert, the busy poll fix and the vdpa iotlb changes, while -next
> picked up the vsock guest_cid annotations, the mmap_prepare conversion
> and the kmalloc_obj refresh that turned the vq->nheads allocation into
> kmalloc_array().  The only one that touches this patch is the nheads
> one, v4 keeps your kmalloc_array() form and just adds the flag.
> 
> v4 against vhost.git linux-next follows in a minute.
> 
> Thanks,
> Tao

Generally my advice is to base things on Linus's tree.
I can handle any conflicts, it's ok to give me something to do)
next is not a development tree at all, it's an integration tree.
Do not base patches off of that.


> > 
> > 
> >> ---
> >> Changes in v3:
> >> - extend the accounting to the vhost-scsi and vhost-vdpa backends,
> >>   whose allocations follow the same per-device pattern, per Stefano's
> >>   review on v2
> >> - rebased on next-20261202; the net/vsock/vhost.c hunks are identical
> >>   to v2, carrying Michael's and Bobby's acks from the earlier versions
> >> Link to v2: https://lore.kernel.org/r/20261120054517.526275-1-cui.tao@linux.dev
> >>
> >> Changes in v2:
> >> - rebased on next-20261118, where the vq->nheads allocation now uses
> >>   kmalloc_objs(); the flag addition follows the new form.  No
> >>   functional change.  Carries Michael's Acked-by from v1.
> >> Link to v1: https://lore.kernel.org/r/20261106131829.3228926-4-cui.tao@linux.dev
> >> ---
> >>  drivers/vhost/net.c   | 14 ++++++++------
> >>  drivers/vhost/scsi.c  | 23 +++++++++++++----------
> >>  drivers/vhost/vdpa.c  | 14 ++++++++------
> >>  drivers/vhost/vhost.c | 17 +++++++++++------
> >>  drivers/vhost/vsock.c |  5 +++--
> >>  5 files changed, 43 insertions(+), 30 deletions(-)
> >>
> >> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> >> index 2adfe3678f76..36f76327610b 100644
> >> --- a/drivers/vhost/net.c
> >> +++ b/drivers/vhost/net.c
> >> @@ -249,7 +249,7 @@ vhost_net_ubuf_alloc(struct vhost_virtqueue *vq, bool zcopy)
> >>  	/* No zero copy backend? Nothing to count. */
> >>  	if (!zcopy)
> >>  		return NULL;
> >> -	ubufs = kmalloc_obj(*ubufs);
> >> +	ubufs = kmalloc_obj(*ubufs, GFP_KERNEL_ACCOUNT);
> >>  	if (!ubufs)
> >>  		return ERR_PTR(-ENOMEM);
> >>  	atomic_set(&ubufs->refcount, 1);
> >> @@ -302,7 +302,8 @@ static int vhost_net_set_ubuf_info(struct vhost_net *n)
> >>  		if (!zcopy)
> >>  			continue;
> >>  		n->vqs[i].ubuf_info =
> >> -			kmalloc_objs(*n->vqs[i].ubuf_info, UIO_MAXIOV);
> >> +			kmalloc_objs(*n->vqs[i].ubuf_info, UIO_MAXIOV,
> >> +				     GFP_KERNEL_ACCOUNT);
> >>  		if  (!n->vqs[i].ubuf_info)
> >>  			goto err;
> >>  	}
> >> @@ -1340,17 +1341,18 @@ static int vhost_net_open(struct inode *inode, struct file *f)
> >>  	struct xdp_buff *xdp;
> >>  	int i;
> >>  
> >> -	n = kvmalloc_obj(*n, GFP_KERNEL | __GFP_RETRY_MAYFAIL);
> >> +	n = kvmalloc_obj(*n, GFP_KERNEL | __GFP_RETRY_MAYFAIL |
> >> +			 __GFP_ACCOUNT);
> >>  	if (!n)
> >>  		return -ENOMEM;
> >> -	vqs = kmalloc_objs(*vqs, VHOST_NET_VQ_MAX);
> >> +	vqs = kmalloc_objs(*vqs, VHOST_NET_VQ_MAX, GFP_KERNEL_ACCOUNT);
> >>  	if (!vqs) {
> >>  		kvfree(n);
> >>  		return -ENOMEM;
> >>  	}
> >>  
> >>  	queue = kmalloc_array(VHOST_NET_BATCH, sizeof(void *),
> >> -			      GFP_KERNEL);
> >> +			      GFP_KERNEL_ACCOUNT);
> >>  	if (!queue) {
> >>  		kfree(vqs);
> >>  		kvfree(n);
> >> @@ -1358,7 +1360,7 @@ static int vhost_net_open(struct inode *inode, struct file *f)
> >>  	}
> >>  	n->vqs[VHOST_NET_VQ_RX].rxq.queue = queue;
> >>  
> >> -	xdp = kmalloc_objs(*xdp, VHOST_NET_BATCH);
> >> +	xdp = kmalloc_objs(*xdp, VHOST_NET_BATCH, GFP_KERNEL_ACCOUNT);
> >>  	if (!xdp) {
> >>  		kfree(vqs);
> >>  		kvfree(n);
> >> diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
> >> index 8beeff06a7a7..ca1bbb95f4a5 100644
> >> --- a/drivers/vhost/scsi.c
> >> +++ b/drivers/vhost/scsi.c
> >> @@ -2020,18 +2020,19 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_virtqueue *vq, int max_cmds)
> >>  	if (svq->scsi_cmds)
> >>  		return 0;
> >>  
> >> -	if (sbitmap_init_node(&svq->scsi_tags, max_cmds, -1, GFP_KERNEL,
> >> +	if (sbitmap_init_node(&svq->scsi_tags, max_cmds, -1, GFP_KERNEL_ACCOUNT,
> >>  			      NUMA_NO_NODE, false, true))
> >>  		return -ENOMEM;
> >>  	svq->max_cmds = max_cmds;
> >>  
> >> -	svq->scsi_cmds = kzalloc_objs(*tv_cmd, max_cmds);
> >> +	svq->scsi_cmds = kzalloc_objs(*tv_cmd, max_cmds, GFP_KERNEL_ACCOUNT);
> >>  	if (!svq->scsi_cmds) {
> >>  		sbitmap_free(&svq->scsi_tags);
> >>  		return -ENOMEM;
> >>  	}
> >>  
> >> -	svq->upages = kzalloc_objs(struct page *, VHOST_SCSI_PREALLOC_UPAGES);
> >> +	svq->upages = kzalloc_objs(struct page *, VHOST_SCSI_PREALLOC_UPAGES,
> >> +				   GFP_KERNEL_ACCOUNT);
> >>  	if (!svq->upages)
> >>  		goto out;
> >>  
> >> @@ -2040,7 +2041,8 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_virtqueue *vq, int max_cmds)
> >>  
> >>  		if (vs->inline_sg_cnt) {
> >>  			tv_cmd->sgl = kzalloc_objs(struct scatterlist,
> >> -						   vs->inline_sg_cnt);
> >> +						   vs->inline_sg_cnt,
> >> +						   GFP_KERNEL_ACCOUNT);
> >>  			if (!tv_cmd->sgl) {
> >>  				pr_err("Unable to allocate tv_cmd->sgl\n");
> >>  				goto out;
> >> @@ -2050,7 +2052,8 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_virtqueue *vq, int max_cmds)
> >>  		if (vhost_has_feature(vq, VIRTIO_SCSI_F_T10_PI) &&
> >>  		    vs->inline_sg_cnt) {
> >>  			tv_cmd->prot_sgl = kzalloc_objs(struct scatterlist,
> >> -							vs->inline_sg_cnt);
> >> +							vs->inline_sg_cnt,
> >> +							GFP_KERNEL_ACCOUNT);
> >>  			if (!tv_cmd->prot_sgl) {
> >>  				pr_err("Unable to allocate tv_cmd->prot_sgl\n");
> >>  				goto out;
> >> @@ -2101,7 +2104,7 @@ vhost_scsi_set_endpoint(struct vhost_scsi *vs,
> >>  	}
> >>  
> >>  	len = sizeof(vs_tpg[0]) * VHOST_SCSI_MAX_TARGET;
> >> -	vs_tpg = kzalloc(len, GFP_KERNEL);
> >> +	vs_tpg = kzalloc(len, GFP_KERNEL_ACCOUNT);
> >>  	if (!vs_tpg) {
> >>  		ret = -ENOMEM;
> >>  		goto out;
> >> @@ -2380,7 +2383,7 @@ static int vhost_scsi_open(struct inode *inode, struct file *f)
> >>  	struct vhost_virtqueue **vqs;
> >>  	int r = -ENOMEM, i, nvqs;
> >>  
> >> -	vs = kvzalloc_obj(*vs);
> >> +	vs = kvzalloc_obj(*vs, GFP_KERNEL_ACCOUNT);
> >>  	if (!vs)
> >>  		goto err_vs;
> >>  	vs->inline_sg_cnt = vhost_scsi_inline_sg_cnt;
> >> @@ -2389,15 +2392,15 @@ static int vhost_scsi_open(struct inode *inode, struct file *f)
> >>  	nvqs += VHOST_SCSI_VQ_IO;
> >>  
> >>  	vs->old_inflight = kmalloc_objs(*vs->old_inflight, nvqs,
> >> -					GFP_KERNEL | __GFP_ZERO);
> >> +					GFP_KERNEL_ACCOUNT | __GFP_ZERO);
> >>  	if (!vs->old_inflight)
> >>  		goto err_inflight;
> >>  
> >> -	vs->vqs = kvzalloc_objs(*vs->vqs, nvqs);
> >> +	vs->vqs = kvzalloc_objs(*vs->vqs, nvqs, GFP_KERNEL_ACCOUNT);
> >>  	if (!vs->vqs)
> >>  		goto err_vqs;
> >>  
> >> -	vqs = kmalloc_objs(*vqs, nvqs);
> >> +	vqs = kmalloc_objs(*vqs, nvqs, GFP_KERNEL_ACCOUNT);
> >>  	if (!vqs)
> >>  		goto err_local_vqs;
> >>  
> >> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> >> index c729efd108d0..9a5bd454fe7b 100644
> >> --- a/drivers/vhost/vdpa.c
> >> +++ b/drivers/vhost/vdpa.c
> >> @@ -120,7 +120,7 @@ static struct vhost_vdpa_as *vhost_vdpa_alloc_as(struct vhost_vdpa *v, u32 asid)
> >>  	if (max_iotlb_entries <= 0)
> >>  		return NULL;
> >>  
> >> -	as = kmalloc_obj(*as);
> >> +	as = kmalloc_obj(*as, GFP_KERNEL_ACCOUNT);
> >>  	if (!as)
> >>  		return NULL;
> >>  
> >> @@ -385,7 +385,7 @@ static long vhost_vdpa_get_config(struct vhost_vdpa *v,
> >>  		return -EFAULT;
> >>  	if (vhost_vdpa_config_validate(v, &config))
> >>  		return -EINVAL;
> >> -	buf = kvzalloc(config.len, GFP_KERNEL);
> >> +	buf = kvzalloc(config.len, GFP_KERNEL_ACCOUNT);
> >>  	if (!buf)
> >>  		return -ENOMEM;
> >>  
> >> @@ -1159,7 +1159,7 @@ static int vhost_vdpa_va_map(struct vhost_vdpa *v,
> >>  			!(vma->vm_flags & (VM_IO | VM_PFNMAP))))
> >>  			goto next;
> >>  
> >> -		map_file = kzalloc_obj(*map_file);
> >> +		map_file = kzalloc_obj(*map_file, GFP_KERNEL_ACCOUNT);
> >>  		if (!map_file) {
> >>  			ret = -ENOMEM;
> >>  			break;
> >> @@ -1521,7 +1521,7 @@ static int vhost_vdpa_open(struct inode *inode, struct file *filep)
> >>  	if (r)
> >>  		goto err;
> >>  
> >> -	vqs = kmalloc_objs(*vqs, nvqs);
> >> +	vqs = kmalloc_objs(*vqs, nvqs, GFP_KERNEL_ACCOUNT);
> >>  	if (!vqs) {
> >>  		r = -ENOMEM;
> >>  		goto err;
> >> @@ -1689,7 +1689,8 @@ static int vhost_vdpa_probe(struct vdpa_device *vdpa)
> >>  	    (vdpa->ngroups > 1 || vdpa->nas > 1))
> >>  		return -EOPNOTSUPP;
> >>  
> >> -	v = kzalloc_obj(*v, GFP_KERNEL | __GFP_RETRY_MAYFAIL);
> >> +	v = kzalloc_obj(*v, GFP_KERNEL | __GFP_RETRY_MAYFAIL |
> >> +			__GFP_ACCOUNT);
> >>  	if (!v)
> >>  		return -ENOMEM;
> >>  
> >> @@ -1711,7 +1712,8 @@ static int vhost_vdpa_probe(struct vdpa_device *vdpa)
> >>  	v->dev.release = vhost_vdpa_release_dev;
> >>  	v->dev.parent = &vdpa->dev;
> >>  	v->dev.devt = MKDEV(MAJOR(vhost_vdpa_major), minor);
> >> -	v->vqs = kmalloc_objs(struct vhost_virtqueue, v->nvqs);
> >> +	v->vqs = kmalloc_objs(struct vhost_virtqueue, v->nvqs,
> >> +			      GFP_KERNEL_ACCOUNT);
> >>  	if (!v->vqs) {
> >>  		r = -ENOMEM;
> >>  		goto err;
> >> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> >> index 2d0238aacc6a..f62ff9e5aa24 100644
> >> --- a/drivers/vhost/vhost.c
> >> +++ b/drivers/vhost/vhost.c
> >> @@ -526,10 +526,14 @@ static long vhost_dev_alloc_iovecs(struct vhost_dev *dev)
> >>  
> >>  	for (i = 0; i < dev->nvqs; ++i) {
> >>  		vq = dev->vqs[i];
> >> -		vq->indirect = kmalloc_objs(*vq->indirect, UIO_MAXIOV);
> >> -		vq->log = kmalloc_objs(*vq->log, dev->iov_limit);
> >> -		vq->heads = kmalloc_objs(*vq->heads, dev->iov_limit);
> >> -		vq->nheads = kmalloc_objs(*vq->nheads, dev->iov_limit);
> >> +		vq->indirect = kmalloc_objs(*vq->indirect, UIO_MAXIOV,
> >> +					    GFP_KERNEL_ACCOUNT);
> >> +		vq->log = kmalloc_objs(*vq->log, dev->iov_limit,
> >> +				       GFP_KERNEL_ACCOUNT);
> >> +		vq->heads = kmalloc_objs(*vq->heads, dev->iov_limit,
> >> +					 GFP_KERNEL_ACCOUNT);
> >> +		vq->nheads = kmalloc_objs(*vq->nheads, dev->iov_limit,
> >> +					  GFP_KERNEL_ACCOUNT);
> >>  		if (!vq->indirect || !vq->log || !vq->heads || !vq->nheads)
> >>  			goto err_nomem;
> >>  	}
> >> @@ -2052,7 +2056,8 @@ static long vhost_set_memory(struct vhost_dev *d, struct vhost_memory __user *m)
> >>  		return -E2BIG;
> >>  	if (max_iotlb_entries <= 0)
> >>  		return -EINVAL;
> >> -	newmem = kvzalloc_flex(*newmem, regions, mem.nregions);
> >> +	newmem = kvzalloc_flex(*newmem, regions, mem.nregions,
> >> +			       GFP_KERNEL_ACCOUNT);
> >>  	if (!newmem)
> >>  		return -ENOMEM;
> >>  
> >> @@ -3414,7 +3419,7 @@ EXPORT_SYMBOL_GPL(vhost_disable_notify);
> >>  struct vhost_msg_node *vhost_new_msg(struct vhost_virtqueue *vq, int type)
> >>  {
> >>  	/* Make sure all padding within the structure is initialized. */
> >> -	struct vhost_msg_node *node = kzalloc_obj(*node);
> >> +	struct vhost_msg_node *node = kzalloc_obj(*node, GFP_KERNEL_ACCOUNT);
> >>  	if (!node)
> >>  		return NULL;
> >>  
> >> diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
> >> index 03a3b833640d..b31262a2b11f 100644
> >> --- a/drivers/vhost/vsock.c
> >> +++ b/drivers/vhost/vsock.c
> >> @@ -719,11 +719,12 @@ static int vhost_vsock_dev_open(struct inode *inode, struct file *file)
> >>  	/* This struct is large and allocation could fail, fall back to vmalloc
> >>  	 * if there is no other way.
> >>  	 */
> >> -	vsock = kvmalloc_obj(*vsock, GFP_KERNEL | __GFP_RETRY_MAYFAIL);
> >> +	vsock = kvmalloc_obj(*vsock, GFP_KERNEL | __GFP_RETRY_MAYFAIL |
> >> +			     __GFP_ACCOUNT);
> >>  	if (!vsock)
> >>  		return -ENOMEM;
> >>  
> >> -	vqs = kmalloc_objs(*vqs, ARRAY_SIZE(vsock->vqs));
> >> +	vqs = kmalloc_objs(*vqs, ARRAY_SIZE(vsock->vqs), GFP_KERNEL_ACCOUNT);
> >>  	if (!vqs) {
> >>  		ret = -ENOMEM;
> >>  		goto out;

