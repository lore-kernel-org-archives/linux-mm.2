Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35ED6606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1S/M3Kd
Received: by kanga.kvack.org (Postfix)
	id 42B656B00EF; Tue, 15 Dec 2026 09:03:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 405576B05B1; Tue, 15 Dec 2026 09:03:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31A5A6B05B2; Tue, 15 Dec 2026 09:03:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0137A6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:03:55 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7E771A075A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:03:55 +0000 (UTC)
X-FDA: 85546386030.21.E8ABC8D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id B7F8E140020
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:03:53 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="F1S/M3Kd";
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797343433;
	b=B+i6magr66FmwiZh60NtISsvl1ieKerWdzYFwCEOCliGpGSERo7djosyvWs6OYjwezbtQk
	b0yLl3zvhX+jLqqO52KZSVry8oS/A+oNNAAtMDd5t3f/z33AGqUCwtJx9UCgfdd1IsMidt
	7ZqatzHnAIYd7S8Cow6QdVwk3Zr9lSY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797343433;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZcgqClmTzCkWVpxFHmZI8r4H7meXLaXo7xQDnTPjfyQ=;
	b=eJ5gzvD9vXvGKTrfMgrweeveB0LcyDomOKeRRtEZM6WureXFB5wKyqK2YfzGhYuNniGJIZ
	wb/8rKD2E4bmDVBAubneVqODMlsKy3tPkWrgz0Pns8G/65+XAkTF5WQHtECUAPfJeMmD5h
	89/Ndd43pB4k25vazdxRQ5AQCNdRdhQ=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="F1S/M3Kd";
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0AD1C44F64;
	Tue, 15 Dec 2026 14:03:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 465A01F01564;
	Tue, 15 Dec 2026 14:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343432;
	bh=ZcgqClmTzCkWVpxFHmZI8r4H7meXLaXo7xQDnTPjfyQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F1S/M3KdyRnjxmqlfm03HkxZsacCp8t/rCLEzkc1hpzwKp4rBpbjgYO037NwChPlq
	 9wjJZT1zg1/jVxIwmJEDyHPwCogQ51BQ/XlGbE8Zpr5btf6Fhgtqpbf0m/Nn78Uaj9
	 ovSTFzEU2vFgPBw/rpTvTNVtsXeo34x3wq13KHhUINKBmxS24QZF/tduJyIq3g5FYe
	 HrCSrIk5KFiIqyXS4f18rXlM2jRyAB6xvdO0yoxZl3cH6uPBn05p/0dZCUQceLK5HO
	 L8JJ2Q+vXivkZNoFSJfVw45Szwky8oyxjIbDxjutATG2PjgLwBQHakMqb2aHtJGlLi
	 ewg/D7xdexnyQ==
Message-ID: <sashiko-outbox-270750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 02/11] virtio_balloon: submit reported pages as
 individual buffers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Brendan Jackman" <jackmanb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Suren Baghdasaryan" <surenb@google.com>, "Jason
 Wang" <jasowang@redhat.com>, "Andrea Arcangeli" <aarcange@redhat.com>, "Dev
 Jain" <dev.jain@arm.com>, "Geert Uytterhoeven" <geert@linux-m68k.org>, "Greg
 Ungerer" <gerg@linux-m68k.org>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?SHVhbmcsIFlpbmc=?= <ying.huang@linux.alibaba.com>, "Lance Yang" <lance.yang@linux.dev>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Magnus Lindholm" <linmag7@gmail.com>, "Matthew
 Wilcox" <willy@infradead.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "Zi Yan" <ziy@nvidia.com>, linux-mm@kvack.org, virtualization@lists.linux.dev, "Ruben
 Hakobyan" <hruben@meta.com>, "Alexander Duyck" <alexander.h.duyck@linux.intel.com>, "Jason
 Wang" <jasowangio@gmail.com>, =?utf-8?b?RXVnZW5pbyBQw6lyZXo=?= <eperezma@redhat.com>, "Xuan
 Zhuo" <xuanzhuo@linux.alibaba.com>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun
 Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>, =?utf-8?b?Qmo=?=
 =?utf-8?b?w7ZybiBSb3kgQmFyb24=?= <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "Trevor
 Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>, "Daniel
 Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>, "Alexandre
 Courbot" <acourbot@nvidia.com>, =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>
In-Reply-To: <39aa33d991a37f2f6e99c5922c852dec281394e7.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
 <39aa33d991a37f2f6e99c5922c852dec281394e7.1797256779.git.mst@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:03:50 +0000
X-Stat-Signature: 6uta16u73met9dk646ywebephayc9xqx
X-Rspam-User:
X-Rspamd-Queue-Id: B7F8E140020
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797343433-805188
X-HE-Meta: U2FsdGVkX18u8HsfL7fOfGVLWe4WxyYG8kab9log0EjnQWZ2fQpxKer3ma3+lhMdO9e/jLQp2fkeu8heFyt03xd80fCBm/Lj7m4mQIY05dGL1/mBXVByXjzFjtEu6+Rp+B5BOSiCwBkz+7SBBL8S/eS4ZQHYsj4rH4afDZF0IgJFPMoInnYgdprajJxQRKmRSGLGFyINN6a6xOqYUPp7hu5fx3XPdbhFlPrCP1x7DJ8KkxFhD4pC8okeTxX43JlL6EsfXvBTCGv5cCVx800R8ydxj/90XLHda0y+Sbdyp8UoOU95IbHOkrLo6NwztdtoMScAMh/hu1nLWrNsfOCqHocir51ZhrIVaIp2YL4jtf6yPjtN3DT19mffAGCjJ4VUNKqYOCYAe57aBbj8MQfqwW4IWi7cqQqrNUGZk1SjhyJ82/8nUu0n0cuAxKr8z6bkuPh11yiUFBtCDCGtci7Oa55RNtUk2igEYXM4hqoRUVNKGFd84h8Wz0sZIiFpiWxyBV92g62nVAaCSIc9CPqX0Q5CnDzZX4ebyoUSpRU0qdjBL0RH+k/JY/Of6nf7z8eHXZwCUDjocedRNR8sDI23e/6DllNJdFJj/DIywYQcg00nD7JB6ZMnBomDQy86INRrpzFwMg/CNGKCco6NNdPNmOIu1tI8cmuQXqETwnJ4JCXdnqeCYLNY6vfDddGQlcofRe29HzY1L0kxTpl5W7yVVb+GID+Uy7hUgbkft1oYceBydzGt8OiKeW8BrVqCQcozsXHPXPYJlGI3tI0Gk1NC3aNxmBRe1NK5vE2QFiDeZ/u3nz3PpCPkp2UhDX1bDtYuoBDN/ce/V3NNic+o7BK/8BmWp8XCa9dEuxpl1RcKmbYaNvarqpMHEsWAfxT+wSEC1j201vWrelRsqki/JYIOGmBq6pB8PO2gokS8/rpe5TP892DzH5HqhK8i1PXtn6dMVxHsPknUA5Y3MKgsN9x
 mvGac1pL
 PazNatZh0sNhX1RzWP/O8GC0ezYK8u74I3W/FY1WOQjtq9+FHtCcpRH80pLVx4A2/ZybZMN5xx5AdVZPEtqxfcSsJn1I1/49+0o/slDcZTNnoT42vpTOG7ykAXuXF6KoTTuBjVv90mLZ8uChMsrEEwxzCjhiXYASElhQPV06UYsB0LtUT4AzukbGDimr/+z8O0io21N3HrL6QHGrUDJWViN7KI3X5ZcKcA90hDeCUNr3FNi3XUS1IuKAWEndCGisDgA155uwL40u9ez0OXtGc52paMhdic1mwoVN1uMky5haa5dTuQvBzi4z0liqf+knB6PXIV5EypVUXtz9jadUH2f0NCdd7FeN9tSeBf0lbMsrDQWzqDy0YN3jhkfl7uepoRHS3VJdO87TxtX9oT6qaKnLx3sbW76vci59Sz6HclOInh8YghkZzaKrUNYNGprJAaoBXEkMcSYlpKvfUx6pmDhy2hQUkcug2xb+3SjeOF2iJ5iHAbTkbm6bM+SDUpr/+oaIEq2Lz1uOWqu2v3/igHFijmsaV2z0m8+/i1bvRBYwupGIHq7s9n7hIxXfk0t2xXutFmlVupSjIimzG5MmnQi/C3bPJmqCGcY56KffC5UEQ7nd0HOMqV3aG9nlSDaL+ndZlqZFbBNWP2C9gF4xYTCstXXXs8EXtHddBoL0kOA2ljOtxWa1YT/beMDJ3AsY9uBZoOyXnPQD+1xuuYkj2v4yCsg3wuNBLNttZIO/JqxArlAnDYe73MMb9gjTUl5aW3uZAMylmZ5RnpUmHHGcwrbeViodDavxm8vU80jSrFrK/GQOSgUpb+vsuEV7Eq4Ei6l5X
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] virtio_balloon: infinite busy-loop on broken reporting_vq
- [Medium] virtio_balloon: per-buffer IRQ storm in page reporting
  without EVENT_IDX
- [Low] virtio_balloon: commit message contradicts code and leaves draft
  TODO
- [Low] virtio_ring: missing READ_ONCE in
  virtqueue_enable_cb_delayed_max_split()
--

commit 56a2bdf44a2faab3f11ee79f6648a0ba9406f4c5
Author: Michael S. Tsirkin <mst@redhat.com>

virtio_balloon: submit reported pages as individual buffers

This patch changes virtballoon_free_page_report() to submit each reported
scatterlist entry as a separate virtqueue buffer instead of a single
multi-descriptor buffer, and disables callbacks on reporting_vq except
while waiting for completions.

> Submit each reported page as a separate virtqueue buffer instead of one
> buffer with an sg list of all pages.  This also avoids indirect
> descriptor allocation (kmalloc in the reporting path).
>
> To avoid multiple buffers causing interrupt storms, keep callbacks
> disabled while we wait for an event.
>
> TODO: as an alternative, keep using virtqueue_enable_cb_delayed
> but add buffers after there's space in the ring.

[Severity: Low]
Is this part of the commit message accurate?

Callbacks are disabled while adding and polling buffers, but
virtballoon_free_page_report() re-enables them with
virtqueue_enable_cb_delayed_max() before sleeping in wait_event().

Also, virtballoon_validate() already clears VIRTIO_RING_F_INDIRECT_DESC
unconditionally, so indirect descriptor allocation was already avoided.
The TODO paragraph also looks like a leftover draft note.

> diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_ball=
oon.c
> index b30a0ca262926..eb84ed9d93cb5 100644
> --- a/drivers/virtio/virtio_balloon.c
> +++ b/drivers/virtio/virtio_balloon.c
> @@ -205,25 +205,53 @@ static int virtballoon_free_page_report(struct page=
_reporting_dev_info *pr_dev_i
>  	struct virtio_balloon *vb =3D
>  		container_of(pr_dev_info, struct virtio_balloon, pr_dev_info);
>  	struct virtqueue *vq =3D vb->reporting_vq;
> -	unsigned int unused, err;
> +	unsigned int i, err =3D 0;
> =20
>  	/* We should always be able to add these buffers to an empty queue. */
> -	err =3D virtqueue_add_inbuf(vq, sg, nents, vb, GFP_NOWAIT);
> +	for (i =3D 0; i < nents; i++) {
> +		struct scatterlist one;
> =20
> -	/*
> -	 * In the extremely unlikely case that something has occurred and we
> -	 * are able to trigger an error we will simply display a warning
> -	 * and exit without actually processing the pages.
> -	 */
> -	if (WARN_ON_ONCE(err))
> -		return err;
> +		sg_init_table(&one, 1);
> +		sg_set_page(&one, sg_page(&sg[i]), sg[i].length,
> +			    sg[i].offset);
> +		err =3D virtqueue_add_inbuf(vq, &one, 1, &sg[i], GFP_NOWAIT);

[Severity: Medium]
Can submitting each scatterlist entry as a separate buffer cause up to 32
interrupts and wakeups per batch when VIRTIO_RING_F_EVENT_IDX is not
negotiated?

When !vq->event, virtqueue_enable_cb_delayed_max() clears
VRING_AVAIL_F_NO_INTERRUPT on split rings (or sets
VRING_PACKED_EVENT_FLAG_ENABLE on packed rings), so the device interrupts
on every completed buffer.  Each reporting batch can contain up to
PAGE_REPORTING_CAPACITY (32) entries, turning a single interrupt and
vb->acked wakeup into up to 32 per batch even when the total batch size is
well below the 4 GiB descriptor-chain limit.

[ ... ]

> +	if (nents) {
> +		unsigned int unused;
> =20
> -	return 0;
> +		virtqueue_kick(vq);
> +
> +		/* When host has read buffer, this completes via balloon_ack. */
> +		i =3D 0;
> +		wait_event(vb->acked, ({
> +			for (;;) {
> +				virtqueue_disable_cb(vq);
> +				while (virtqueue_get_buf(vq, &unused))
> +					i++;
> +
> +				/* Stop waiting if device used all that we added. */
> +				if (i >=3D nents)
> +					break;
> +
> +				if (virtqueue_enable_cb_delayed_max(vq))
> +					break;
> +			}
> +			i >=3D nents;
> +		}));
> +	}

[Severity: High]
Can this loop spin forever without yielding if reporting_vq becomes broken?

When vq->broken is set (for example via BAD_RING() in virtqueue_get_buf()
on a malformed descriptor id, or via virtio_break_device() while used
entries remain unread), virtqueue_get_buf() returns NULL without advancing
last_used_idx, leaving i < nents.  Unlike virtqueue_enable_cb_delayed(),
virtqueue_enable_cb_delayed_max() from commit "virtio_ring: add
virtqueue_enable_cb_delayed_max" does not return true when vq->broken is
set, so its split and packed helpers keep seeing the unread used ring
entry and returning false.

Because the inner for (;;) loop never breaks or schedules, this turns the
pre-existing sleeping wait_event() hang into a CPU soft lockup and RCU
stall in the reporting kworker.  Returning true on vq->broken in
virtqueue_enable_cb_delayed_max() would prevent the busy-spin, and
checking virtqueue_is_broken(vq) here would avoid hanging altogether.

[Severity: Low]
Does calling virtqueue_enable_cb_delayed_max() on a split ring trigger a
data race on vq->split.vring.used->idx?

In commit "virtio_ring: add virtqueue_enable_cb_delayed_max",
virtqueue_enable_cb_delayed_max_split() reads vq->split.vring.used->idx
directly instead of using vring_read_split_used_idx(vq), which wraps the
device-writable ring read in READ_ONCE() as all other readers in
drivers/virtio/virtio_ring.c do.  Exercising it here will trigger KCSAN
warnings on split virtqueues and leaves the read unprotected against
compiler reloading or tearing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796055726.gi=
t.mst@redhat.com?part=3D2

