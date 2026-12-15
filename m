Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D845F606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkhikUH5
Received: by kanga.kvack.org (Postfix)
	id C43C86B05BA; Tue, 15 Dec 2026 09:04:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BF5EA6B05BB; Tue, 15 Dec 2026 09:04:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B32AD6B05BC; Tue, 15 Dec 2026 09:04:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8D6A36B05BA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:04:13 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1DD86A8459
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:04:08 +0000 (UTC)
X-FDA: 85546386576.23.B90CE15
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 64303180017
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:04:06 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KkhikUH5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797343446;
	b=BLS0i53bLnmDH6rePNo/CYxwcS0z1SySMv8WgNEl2s1CACN/PcSPzTRTP6zAyyDgoLrY9O
	OaTnS2aRqAkknwpSFL5jjFBYyF+SYcdwatMLcHCNtC586mbIyBcwrbUoRllCfBmQ7LDS12
	B04cVqsSF3OWN1AUQWObFlkvJmIOb7s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797343446;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NIV1Ng1ot88oi0obtXI+T+ZDkxjXlqkQhtCM1BF1as4=;
	b=vDsw91fKF7zfs7LXSl4rx9q1LYhUXujstoxLVBfNO/WMa3Dfcx7d0XLCwKxroETvRCgDRQ
	c0OCq4Mwuse6xD3fW1k1DtCtP5stQbplVwR4ialwlhdWtHIN3W48hnXCrP0nRbQpl16Lw/
	z4bz+W1VCi1/ddEvUGlTznhJRHGCdfE=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KkhikUH5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9B61F45874;
	Tue, 15 Dec 2026 14:04:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F0281F01565;
	Tue, 15 Dec 2026 14:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343445;
	bh=NIV1Ng1ot88oi0obtXI+T+ZDkxjXlqkQhtCM1BF1as4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KkhikUH5KVJ2U9fFV0uJ6xs3ajVuLhGaRVqRrJncpLiFI1BuHtJrtSGcuWc5LWglM
	 xgoGOH7YdrO83mu4r6weClww8lgg3G63AIe+GGzBVEeBMvzuVVrNHfIg89yZ4EJ3vW
	 JdIIrEbkQyyhdsCIxBrNVI7J13oU3+WldkfO2xZrPt16m/klFUU6hSHrwoCEYjNpVS
	 VDup7nVClACrDWyrEulU4znnxSxfotRY6Zptjwjfw/XXeL3yWxoJ4Z74cm7Q0L+j6D
	 1hIZOu4A5Nvk57Q3f+//HGvCiDOEgGarlfoOXc9FWgPz4oVzvgqurytCLpzgh5d58E
	 k0+fWk2QKUwGg==
Message-ID: <sashiko-outbox-270758@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 10/11] virtio_balloon: add DEVICE_INIT_REPORTED
 feature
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
 Wilcox" <willy@infradead.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "Zi Yan" <ziy@nvidia.com>, linux-mm@kvack.org, virtualization@lists.linux.dev, "Jason
 Wang" <jasowangio@gmail.com>, =?utf-8?b?RXVnZW5pbyBQw6lyZXo=?= <eperezma@redhat.com>, "Xuan
 Zhuo" <xuanzhuo@linux.alibaba.com>
In-Reply-To: <c5be31e888c7ddf1269e08f78d742bac969cdfd2.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
 <c5be31e888c7ddf1269e08f78d742bac969cdfd2.1797256779.git.mst@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:04:04 +0000
X-Rspamd-Queue-Id: 64303180017
X-Stat-Signature: w3ss1p9yp994cgngc4y5jmnwu9xe5gjt
X-Rspam-User:
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797343446-995462
X-HE-Meta: U2FsdGVkX18Hyw6rB6wQmsdnSTqSBkXKiR2XJV5EXYyytS1HL92WeSjNDFuWPCmEDNr+Wj6oUnJUGconOiOu6pdlJTN5gRkTrQcTg5k4t0VpzkKwdsIHL2qS5TJFz9WYK/XlUNjhDHGEaZJ7KXfL2Thd6EMs7cGRVI131jr8IkTikyPPTAzHN2lmQnMvtTh6yGtxS8do7hMoJw+B4AO+IwmrR8lRCSJDeTKmVphdyz1kpTu1BZSqbuRO5NtvXb8le0TBIcXM/Dgzm+fHbMGQMEe46bZTuywP4lFtkYUIYesOJ8K/8VQibczNWcsS8zf/kUJ8m+SHj8D5owO4LNphCp43bK1VrJR1YcK3kbDQCpynDIRGwq4L9jHvvokMIhKbf8+XGpIGN66UY6h/T9XHV8c9Ndg43/u5WDDd+YZJkVmUZGYP+GvKQD7H7hwFmtuW4ZxPI9M0ODvhTyIaFY1oFskWkHqPyvAYClGY8M1ZlXeCdH0OoBeaEy7BVUUowBYTmr5V4IuoqY4fKb9PNoglgJAFBN31HAJKQKXIBXHscNr/+jZlX/Sj2tRpr3fpcFVEIXFbCc3yHc0KWEacXRUAjRDzDyRVJBq4QJMaj1e4LMh9fbW9mwwOEKf6WinMAiZMH5URYH5FCmQ151qM/qesGtR90Tsb1nfUQR8qpZYv5EFECUx+opWPW4p/eRW8anM8Hx5Kf2zH98+mcF8a/NjgbfISbPDvSbsMceehJi+jrcwImjpt8FgyZEkBWhg59398u3NpCUQAqBK7cxc0qdnFm6LJ7Q9bltvG9emcq2gTFJSDJdAlgeWrLF5BXvSgtUVNlvCcGti6U2QU1cfvh91oDwrsMDiLjed+P+2KttEXUfdj41aMD2x65UPXENp2PndvpO8K56PUWAkiDXNPmMt00FsO7x8mm1ovv2dqoGBDYoHt4Ah8vUojxQhSCOGR0Slt7g2pGRfsDisQ/DM+CnK
 6kt20BKP
 nYip3Ob2cZBI/7z/cdoND+w1emQVIRKADlVHjy2nlXyfmZFcsT9lVuHFZ8NseFkWAlBIwA7zNs9NexHRWNTOETldlrkugZ2Rmh2+yhONyWS0VcblTs6C8QQ9QxYuhoj0fNvPD37jZ/yv8Hh+gGan3K4ELeYwV0GC97230kmgeYGjZGxDlcowKc+DHXpI/063NpH0iLl8hnpt0vxRkwvgTexWZr6ESsLIdE0uL8QNKPxK2wfF1W4txCnF5lrVpKIcgwzMQPNhsBGoiixQOpLwPKBYDtwEzMOICZ7CB95xZcFL38soVvRE9UNX9CSR9NDbFwYK7RP3s2BJAcXoPEJQG6+nOBXFag+N+EM1fhmHg16btgseMbwxohIcfmNN/BVoHLzi4l7S2KM4BwlwRzLsRZkbEmML0q7YDEgAUWmsR/lcIl0AzcguUZpdZifh1/PuxZNO3tdKjOjHEHVE0TYsSf6Ki+x9AmpZ6wOtnDyFJfMcRVZG0n3PL+e33hzYO0gi6AE7ZbGVoT4tD+cdS3NGpo1V6aHb0CmCfPNqKLavQ6yvRrtwo9yh70WkMgiX3P6Vec7TOwutrXuxLWHXClTN2frhHEyaiafraXZBrYqLjL5jcf96tPamYPpjjKpfeS8qGtSDOYEPqMOwiTIehsiKV00r4Kz6WbmcfxaiHh/BFKLxrQAw0WeDeKGRsxyCZgaZ2XmmuyL+qenrSbZZypm4naEJZBGteQLqg3VQcYyaSkZfDWwnC0Okp3kPJKamSrORgJdodbFXmMwCw+eimT0RPzbA+ciVGTAq7ElWiCrqPaOcOXaLt0IjkTIHO2JrSLHqHoO4z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] virtio_balloon: init_on_free broken on -EIO in
  virtballoon_free_page_report()
- [Medium] virtio_balloon: single length mismatch aborts page reporting
  and churns
--

commit 710013769ecb4f4cb9fb96dc703c1ddde183c2b7
Author: Michael S. Tsirkin <mst@redhat.com>

virtio_balloon: add DEVICE_INIT_REPORTED feature

This commit adds the VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED feature bit to
indicate that the host zeroes reported pages, allows reporting under
init_on_free without PAGE_POISON, and checks that each completed reporting
buffer was consumed in full.

> diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_ball=
oon.c
> index eb84ed9d93cb5..142f11394b6fc 100644
> --- a/drivers/virtio/virtio_balloon.c
> +++ b/drivers/virtio/virtio_balloon.c

[ ... ]

> @@ -237,8 +237,12 @@ static int virtballoon_free_page_report(struct page_=
reporting_dev_info *pr_dev_i
>  		wait_event(vb->acked, ({
>  			for (;;) {
>  				virtqueue_disable_cb(vq);
> -				while (virtqueue_get_buf(vq, &unused))
> +				while ((completed =3D virtqueue_get_buf(vq, &len))) {
>  					i++;
> +					if (pr_dev_info->host_zeroes_pages &&
> +					    len !=3D completed->length)
> +						err =3D -EIO;
> +				}

[Severity: Medium]
Does collapsing any single length mismatch into a batch-wide -EIO abort
page reporting across all zones and cause repeated retry churn?

If the host skips discarding even one range (for example, a pinned or
non-discardable range returning len =3D=3D 0), page_reporting_cycle() passes
!err to page_reporting_drain(), dropping both PG_reported and PG_zeroed
for every page in the batch.

page_reporting_process_zone() and page_reporting_process() then abort all
remaining migratetypes, higher orders, and zones.  Since PG_reported is
never set on the offending page, each later reporting wakeup repeats the
same isolation, virtqueue_kick(), and -EIO abort.

[ ... ]

> @@ -1229,9 +1241,13 @@ static int virtballoon_validate(struct virtio_devi=
ce *vdev)
>  	 */
>  	if (!want_init_on_free() && !page_poisoning_enabled_static())
>  		__virtio_clear_bit(vdev, VIRTIO_BALLOON_F_PAGE_POISON);
> -	else if (!virtio_has_feature(vdev, VIRTIO_BALLOON_F_PAGE_POISON))
> +	else if (!virtio_has_feature(vdev, VIRTIO_BALLOON_F_PAGE_POISON) &&
> +		 !virtio_has_feature(vdev, VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED))
>  		__virtio_clear_bit(vdev, VIRTIO_BALLOON_F_REPORTING);

[Severity: Medium]
Can keeping VIRTIO_BALLOON_F_REPORTING enabled under want_init_on_free()
without VIRTIO_BALLOON_F_PAGE_POISON return unzeroed pages to the buddy
freelist on -EIO?

If the host modifies a reported page without zeroing it in full and
returns len !=3D completed->length, virtballoon_free_page_report() returns
-EIO without re-zeroing the page.  page_reporting_drain() then skips
__SetPageZeroed() and calls __putback_isolated_page() directly.

Under want_init_on_free(), omitting PG_zeroed does not trigger
allocation-time zeroing:

mm/page_alloc.c:post_alloc_hook() {
    ...
	bool init =3D !want_init_on_free() && want_init_on_alloc(gfp_flags) &&
			!should_skip_init(gfp_flags) && !PageZeroed(page);
    ...
}

Subsequent __GFP_ZERO kernel and userspace anonymous page allocations
will then receive non-zero memory.  When want_init_on_free() is active,
should the -EIO mismatch path re-zero affected pages before returning
them to the freelist?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796055726.gi=
t.mst@redhat.com?part=3D10

