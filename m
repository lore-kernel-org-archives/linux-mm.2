Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26415606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dDARfLAb
Received: by kanga.kvack.org (Postfix)
	id 47E466B05B1; Mon, 14 Dec 2026 09:02:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 454516B05B2; Mon, 14 Dec 2026 09:02:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3432B6B05B3; Mon, 14 Dec 2026 09:02:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 067596B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:02:51 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 84961C03C1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:02:51 +0000 (UTC)
X-FDA: 85542754542.26.F9BE543
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf12.hostedemail.com (Postfix) with ESMTP id 1E87340015
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:02:48 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=dDARfLAb;
	spf=pass (imf12.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797256969;
	b=ci3evMXkTq3WVN5lIJrf99P8XOXm8xlcYfhYXViYHk/y6OJF1BwkKfisCM8wble9UVyObt
	wHaJuHKQ5CeeNrh53SnrFElDabuvgZCo34GRIog9hjvf2H6bGnNTEGooy35LLbPvwXr53h
	xcFDpTmp4AqmUb2o6rJFaorWirZeEU4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797256969;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mEMmlCeAnZbfga0Jz65oZMM2ndj8f0GI/jGsh6nqltc=;
	b=KRcMH/7r+ilxzHXnOFaIaGbp/0VsL4sEu+a/TBYNIeJCOMSQ3C+t5Ax3jlTas4QBTx6y/B
	Fdy/lfMLzPA43JSCmcrZUkyPNaqxQIvNvInaGqcXiDjyOkfJMbIz4hnasHEb3MqVFE+n0H
	jgM9Ob08rmvyiMsmRyDyDhH0b45mPEM=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=dDARfLAb;
	spf=pass (imf12.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256968;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mEMmlCeAnZbfga0Jz65oZMM2ndj8f0GI/jGsh6nqltc=;
	b=dDARfLAbWIuoeetz9XRh4T1IjgHbj3LaRhAcGJzf+NkhCuAOhIUfmaV9c9k8gEXcbhl6lp
	VYaHHFR/o51PLfnImWjEfjmHKIiEcdJzYb6qcfedjid4vfxaoU7lqcQOUZp2ZdmUTylTjp
	eFxKDP1b+vz/dVVrCFe6IUSn9xgci0c=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-581-PyOQlj-NO02VFyQaRqBYkw-1; Mon, 14 Dec 2026 14:02:46 +0000
X-MC-Unique: PyOQlj-NO02VFyQaRqBYkw-1
X-Mimecast-MFC-AGG-ID: PyOQlj-NO02VFyQaRqBYkw_1797256965
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c505f26e9e1so5297266b.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:02:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256965; x=1797861765;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mEMmlCeAnZbfga0Jz65oZMM2ndj8f0GI/jGsh6nqltc=;
        b=NzKFAst1Gu5CRQc/orcdIfVF59k5AnQXl0R4Yjz/lAiofZZmjobnOEfjr4c0h5n7BQ
         p0MToOXflkcuTIf6f2Q5zmAxdBfM0xB19PADtkbVTzYFAEPYwS5kiEJ4Pb5JKLYa5PtJ
         upY2bi3P4KIvLEOmqjO0r5xJkZcy0N9817zIUJOAVzz71fWgSHKfh8svhAS3tObt04iN
         DKZHcUCtFIM52/GufZOPES4y0gUnEY8F9i3jDVAraKBYsaWRxAxEgYPbhMy8m7Ncig1d
         uEHci+9dCidSD0Vxn55WfHbRCoBjFZX3H14Hzv6VmBaxx/9fC9ZmF40e61PknL/3JCIK
         nzSw==
X-Forwarded-Encrypted: i=1; AL+hErFoHAMdNUfrw8QMBE1T/8go4oT5lLpLRscClIXFGTmTYZbrGLoOu6kgQekNxVa6+CRmyn1bt05CUA==@kvack.org
X-Gm-Message-State: AB4q+uHK8tPBj8nZQw4QpS+IeWkN1XlbjBc5odeXrtY+sp1FSdZouYEI
	2ryIkH+1kM7sQkoNW9XUyctZq+ZI1P6hQJAS5OnORRb8Fkun+AX3wRLxvZVezIvHstqcfS+h4SK
	kzLadsdC6o1oMZwkyA4JA7qMSzDXVfqwvb8Fd00+dcdfbM1nE2JZ8
X-Gm-Gg: AZFdTZfYGrW/jxCzCLDS01ak0gdxTNnT29FJgnFIxu3s8wiv4R3l7xirQrCAWgURVsV
	ihlszH79oG6sj5rRBHtgSqbp5WTugeXrk/4d4tXh4HDtQ0tyJgeY4Wy04bGxdlx0OqWx1TKm/2I
	iTY5eD4VJND8CASlaubwypQyLZRxubLyy4AGOGhICrZ692q7s7pkHFMLtrn4nVRz1om0lJLzUDx
	VrrwnumSL7Od8u7z4uQhOeRwlXSp54WyBuRfSphZTRmfSJLZEIEgWZxDL+58LSLyOMlyPKoEX4h
	9GT1147hkBr+IdTVzQvXiBHA4RKQK3jwk8NKq3K01DTr1/M7QGIoNoXWi35T3jmCXZw6AyBsOt2
	2JCqvI/Y5JWKEuLVrAq8EQApQVJSfAkA6ih6r6FEn4A==
X-Received: by 2002:a17:906:5187:20b0:c55:c0e1:ef2a with SMTP id a640c23a62f3a-c5639e8f685mr5582166b.24.1797256964298;
        Mon, 14 Dec 2026 06:02:44 -0800 (PST)
X-Received: by 2002:a17:906:5187:20b0:c55:c0e1:ef2a with SMTP id a640c23a62f3a-c5639e8f685mr5570566b.24.1797256963218;
        Mon, 14 Dec 2026 06:02:43 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d2616casm10464338f8f.50.2026.12.14.06.02.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:02:42 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:39 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	Ruben Hakobyan <hruben@meta.com>, Jason Wang <jasowangio@gmail.com>,
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Subject: [PATCH v12 01/11] virtio_ring: add virtqueue_enable_cb_delayed_max
Message-ID: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
References: <cover.1796055726.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <cover.1796055726.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: OhgR3Li4OHjdA8Lbgoc8IFxaKeN_BXhu2_5WDhM4vyM_1797256965
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1E87340015
X-Rspam-User:
X-Stat-Signature: nx3g4ycgb87chi7ipio3ddwop3ymh9dh
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797256968-679037
X-HE-Meta: U2FsdGVkX1+E/uCQr+tBHAUOmZAZnnzPMrrEz/R71dZUBh7v1U6X104vxBWs+4jU/mrzTelrrfSm6Nm7/x17x60Yey2+0V80G1xsnKnQajxQfya43Tf+24iKdHCLWu7Y8CmvbPdSEN5T7ww/pHl/vXtPh2pfX3qizB2XvNclQLaUq+GcNqSS1w1LkZIrkeeBbO9tuSSaa104hSzFhp8kJFEl85tZIXSuwUuviqhLVa2I2i4ppsO8RrS33sgZJahv7TzHHA26qI6IqXLXEUN7TqGTFGoMfyqriVqiuj1iar25Eg2uXNZveknsCI+klhskS3JXXda8hoJK+VwoyNwnTsOtOxFiWJ0FjbgZFNKdh3xIAgDpaG9X8Flvkn/SwuIiMp9G3QQLhVpv3cO0kfPl7eIVmUouMpabf6Wxe/8VAzDA7W5CHODMEqeG/0KV8yzxYgzqHs/fMSc+5EXdCHviz3PVrslizdBt/PekXWAISK8aiKO7bHbBA4nPRncNxS3+tkdndGs+MCpAlcXjIDEJXKxd15lRDjZ2SKgihpPX7hPLMEzZAIRdynBQ1QTbvuUubS0SLeOJbqN96mpK3RbEl7pCQCoUyk8ilLGUnl9Kgyn83pWhItO/KPcon3KVIOdyYXHQ9WOV4DsZz9M/8OE3X1rlceWA+br6TktPOGPYRtQpCJAnVPHPRADSU24CNW6IbRSmPgvH/f4YYtEQTn6B6Mz+JE0hItj93eTjYGyiZ1FffckuhcCHxEBNev+Iw36P1yCq8sD0CsO5HtofJBbaCCcgkle4DdlXxos4LGTZo8PhdKUzX6PN/sSRf8OQYbeggfoQEBp5k3rO+VoKgLqyAxBSXPiRschokRJg7Qq0nlfe1wZPrbcvIvfqeWoO7JHgZthuvaoW8HpHgmrUI64XhKFHZ18qB/wMqW1VnIdhPmlwrxtf1SZbR2t1oLnWWwqy9jZRK3CvcMTzmSaEBV3
 591gaGZW
 nAi+/S8+80E0ErVhxD0a/N/fFji+02Y5feK6Tm1Ll/q0w/XA0Hof5nrN23vqgZDov/em6KH2E0O54HAzVJCdkgDjVXJ56Bb7U9fDQlDbTmBDkkBCUPPKX9y+XgkIx3lmh/UbGa+RL3TotBR3hxvlVyinSowBzHH0vPuGgmGqOxGccRW1mEKMHVxA7aKtaV9EnBCqtyj1Qz29CH4HZPd2CNVKIHjFsZsHToL/ABIUCCGNFr1oXaDC3HJ98QQHCxevcR0HOoJGeXvfI5DQPUkiBleyVuxIdsHWVXiQZlWLlr1UHkixio65hUGa7F0eHrukQt/Qk50p3ANph6EtqhO2mn+6NsqfAdPz+TD6UihRow6er6r/OXLyDzVM1VQiShwPAGIIgjpD49Jns2sdyQZrqbOPJPg4+MwGFJ1JZwDmYzbzFcyMt0Kjv4fiZeUAXE3mzEzD5UvPP24hBOgBK2BHmHlAgO0bGTHjcYFJDh5asu+jcFjCOTcjUwJlFVm37PhIIb798Ijp0lx3REoU5MB0sNEqJWkkp6Jep05IMdXrp14hiOKOS6doWSh+n9fSXyxFg2bNOFQtua3MViV7g08lIz3/ZJ+N2CjNycuyumeRjliJU3qDqLMkLmRLQVQ8Vrx1Lxd5Gk8DRgjPZjy6P9+rRpXqb7Ipe8ZgQS4bB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

virtqueue_enable_cb_delayed places the used event at 3/4 of the
currently queued buffers, so with VIRTIO_RING_F_EVENT_IDX the device
interrupts early and often - this is a good fit for drivers that poll
and process buffers as they trickle in, like virtio net.

Some drivers queue a batch of buffers and then sleep waiting for the
whole batch to complete.  For these, an interrupt before the last
buffer is used is pure waste.

To fix, add virtqueue_enable_cb_delayed_max: same API, but the used
event is placed at the last currently queued buffer, so the device
only notifies us once it has used everything.

Tested-by: Ruben Hakobyan <hruben@meta.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <32e21059adb6cb1fd08c3f4426a313c77cf450ec.1793057483.git.mst@redhat.com>
---
 drivers/virtio/virtio_ring.c | 127 +++++++++++++++++++++++++++++++++++
 include/linux/virtio.h       |   2 +
 2 files changed, 129 insertions(+)

diff --git a/drivers/virtio/virtio_ring.c b/drivers/virtio/virtio_ring.c
index ab7f38fd05b0a..752090f8e4b94 100644
--- a/drivers/virtio/virtio_ring.c
+++ b/drivers/virtio/virtio_ring.c
@@ -180,6 +180,7 @@ struct virtqueue_ops {
 	bool (*kick_prepare)(struct vring_virtqueue *vq);
 	void (*disable_cb)(struct vring_virtqueue *vq);
 	bool (*enable_cb_delayed)(struct vring_virtqueue *vq);
+	bool (*enable_cb_delayed_max)(struct vring_virtqueue *vq);
 	unsigned int (*enable_cb_prepare)(struct vring_virtqueue *vq);
 	bool (*poll)(const struct vring_virtqueue *vq,
 		     unsigned int last_used_idx);
@@ -1169,6 +1170,43 @@ static bool virtqueue_enable_cb_delayed_split(struct vring_virtqueue *vq)
 	return true;
 }
 
+static bool virtqueue_enable_cb_delayed_max_split(struct vring_virtqueue *vq)
+{
+	u16 bufs;
+
+	START_USE(vq);
+
+	/* We optimistically turn back on interrupts, then check if there was
+	 * more to do. */
+	/* Depending on the VIRTIO_RING_F_USED_EVENT_IDX feature, we need to
+	 * either clear the flags bit or point the event index at the next
+	 * entry. Always update the event index to keep code simple. */
+	if (vq->split.avail_flags_shadow & VRING_AVAIL_F_NO_INTERRUPT) {
+		vq->split.avail_flags_shadow &= ~VRING_AVAIL_F_NO_INTERRUPT;
+		if (!vq->event)
+			vq->split.vring.avail->flags =
+				cpu_to_virtio16(vq->vq.vdev,
+						vq->split.avail_flags_shadow);
+	}
+	/* Point the used event one entry before the last queued buffer:
+	 * the device signals when it passes the event, so this makes it
+	 * notify us exactly once it has used everything. */
+	bufs = (u16)(vq->split.avail_idx_shadow - vq->last_used_idx) - 1;
+
+	virtio_store_mb(vq->weak_barriers,
+			&vring_used_event(&vq->split.vring),
+			cpu_to_virtio16(vq->vq.vdev, vq->last_used_idx + bufs));
+
+	if (unlikely((u16)(virtio16_to_cpu(vq->vq.vdev, vq->split.vring.used->idx)
+						- vq->last_used_idx) > bufs)) {
+		END_USE(vq);
+		return false;
+	}
+
+	END_USE(vq);
+	return true;
+}
+
 static void *virtqueue_detach_unused_buf_split(struct vring_virtqueue *vq)
 {
 	unsigned int i;
@@ -2400,6 +2438,68 @@ static bool virtqueue_enable_cb_delayed_packed(struct vring_virtqueue *vq)
 	return true;
 }
 
+static bool virtqueue_enable_cb_delayed_max_packed(struct vring_virtqueue *vq)
+{
+	u16 used_idx, wrap_counter, last_used_idx;
+	u16 bufs;
+
+	START_USE(vq);
+
+	/*
+	 * We optimistically turn back on interrupts, then check if there was
+	 * more to do.
+	 */
+
+	if (vq->event) {
+		/* Point the event one entry before the last queued buffer:
+		 * the device signals when it passes the event, so this
+		 * makes it notify us exactly once it has used everything. */
+		bufs = vq->packed.vring.num - vq->vq.num_free - 1;
+		last_used_idx = READ_ONCE(vq->last_used_idx);
+		wrap_counter = packed_used_wrap_counter(last_used_idx);
+
+		used_idx = packed_last_used(last_used_idx) + bufs;
+		if (used_idx >= vq->packed.vring.num) {
+			used_idx -= vq->packed.vring.num;
+			wrap_counter ^= 1;
+		}
+
+		vq->packed.vring.driver->off_wrap = cpu_to_le16(used_idx |
+			(wrap_counter << VRING_PACKED_EVENT_F_WRAP_CTR));
+
+		/*
+		 * We need to update event offset and event wrap
+		 * counter first before updating event flags.
+		 */
+		virtio_wmb(vq->weak_barriers);
+	}
+
+	if (vq->packed.event_flags_shadow == VRING_PACKED_EVENT_FLAG_DISABLE) {
+		vq->packed.event_flags_shadow = vq->event ?
+				VRING_PACKED_EVENT_FLAG_DESC :
+				VRING_PACKED_EVENT_FLAG_ENABLE;
+		vq->packed.vring.driver->flags =
+				cpu_to_le16(vq->packed.event_flags_shadow);
+	}
+
+	/*
+	 * We need to update event suppression structure first
+	 * before re-checking for more used buffers.
+	 */
+	virtio_mb(vq->weak_barriers);
+
+	last_used_idx = READ_ONCE(vq->last_used_idx);
+	wrap_counter = packed_used_wrap_counter(last_used_idx);
+	used_idx = packed_last_used(last_used_idx);
+	if (is_used_desc_packed(vq, used_idx, wrap_counter)) {
+		END_USE(vq);
+		return false;
+	}
+
+	END_USE(vq);
+	return true;
+}
+
 static void *virtqueue_detach_unused_buf_packed(struct vring_virtqueue *vq)
 {
 	unsigned int i;
@@ -2724,6 +2824,7 @@ static const struct virtqueue_ops split_ops = {
 	.kick_prepare = virtqueue_kick_prepare_split,
 	.disable_cb = virtqueue_disable_cb_split,
 	.enable_cb_delayed = virtqueue_enable_cb_delayed_split,
+	.enable_cb_delayed_max = virtqueue_enable_cb_delayed_max_split,
 	.enable_cb_prepare = virtqueue_enable_cb_prepare_split,
 	.poll = virtqueue_poll_split,
 	.detach_unused_buf = virtqueue_detach_unused_buf_split,
@@ -2738,6 +2839,7 @@ static const struct virtqueue_ops packed_ops = {
 	.kick_prepare = virtqueue_kick_prepare_packed,
 	.disable_cb = virtqueue_disable_cb_packed,
 	.enable_cb_delayed = virtqueue_enable_cb_delayed_packed,
+	.enable_cb_delayed_max = virtqueue_enable_cb_delayed_max_packed,
 	.enable_cb_prepare = virtqueue_enable_cb_prepare_packed,
 	.poll = virtqueue_poll_packed,
 	.detach_unused_buf = virtqueue_detach_unused_buf_packed,
@@ -2752,6 +2854,7 @@ static const struct virtqueue_ops split_in_order_ops = {
 	.kick_prepare = virtqueue_kick_prepare_split,
 	.disable_cb = virtqueue_disable_cb_split,
 	.enable_cb_delayed = virtqueue_enable_cb_delayed_split,
+	.enable_cb_delayed_max = virtqueue_enable_cb_delayed_max_split,
 	.enable_cb_prepare = virtqueue_enable_cb_prepare_split,
 	.poll = virtqueue_poll_split,
 	.detach_unused_buf = virtqueue_detach_unused_buf_split,
@@ -2766,6 +2869,7 @@ static const struct virtqueue_ops packed_in_order_ops = {
 	.kick_prepare = virtqueue_kick_prepare_packed,
 	.disable_cb = virtqueue_disable_cb_packed,
 	.enable_cb_delayed = virtqueue_enable_cb_delayed_packed,
+	.enable_cb_delayed_max = virtqueue_enable_cb_delayed_max_packed,
 	.enable_cb_prepare = virtqueue_enable_cb_prepare_packed,
 	.poll = virtqueue_poll_packed,
 	.detach_unused_buf = virtqueue_detach_unused_buf_packed,
@@ -3289,6 +3393,29 @@ bool virtqueue_enable_cb_delayed(struct virtqueue *_vq)
 }
 EXPORT_SYMBOL_GPL(virtqueue_enable_cb_delayed);
 
+/**
+ * virtqueue_enable_cb_delayed_max - callback for all queued buffers
+ * @_vq: the struct virtqueue we're talking about.
+ *
+ * Like virtqueue_enable_cb_delayed, but with VIRTIO_RING_F_EVENT_IDX
+ * the used event is placed at the last currently queued buffer, so the
+ * device only notifies us once it has used everything we queued.
+ *
+ * Returns "true" if the callback is armed and we can sleep waiting
+ * for the notification, or "false" if some buffers were already used
+ * and we should poll instead.
+ */
+bool virtqueue_enable_cb_delayed_max(struct virtqueue *_vq)
+{
+	struct vring_virtqueue *vq = to_vvq(_vq);
+
+	if (vq->event_triggered)
+		data_race(vq->event_triggered = false);
+
+	return VIRTQUEUE_CALL(vq, enable_cb_delayed_max);
+}
+EXPORT_SYMBOL_GPL(virtqueue_enable_cb_delayed_max);
+
 /**
  * virtqueue_detach_unused_buf - detach first unused buffer
  * @_vq: the struct virtqueue we're talking about.
diff --git a/include/linux/virtio.h b/include/linux/virtio.h
index f923e42cfd011..0e209190c391a 100644
--- a/include/linux/virtio.h
+++ b/include/linux/virtio.h
@@ -114,6 +114,8 @@ bool virtqueue_poll(struct virtqueue *vq, unsigned);
 
 bool virtqueue_enable_cb_delayed(struct virtqueue *vq);
 
+bool virtqueue_enable_cb_delayed_max(struct virtqueue *vq);
+
 void *virtqueue_detach_unused_buf(struct virtqueue *vq);
 
 unsigned int virtqueue_get_vring_size(const struct virtqueue *vq);
-- 
MST


