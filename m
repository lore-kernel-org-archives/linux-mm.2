Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87433606A321
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 17:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dh96aJoe
Received: by kanga.kvack.org (Postfix)
	id 944866B05B1; Mon, 14 Dec 2026 12:51:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8CE7A6B05B2; Mon, 14 Dec 2026 12:51:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7701C6B05B4; Mon, 14 Dec 2026 12:51:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F28856B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:51:35 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6D07C1A02F5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:51:35 +0000 (UTC)
X-FDA: 85543330950.06.F369E83
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf20.hostedemail.com (Postfix) with ESMTP id 1F9811C000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:51:32 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=Dh96aJoe;
	spf=pass (imf20.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797270693;
	b=JtqgBkqv4ipozhMJd1SLzZn5yvv7LchaAozFb/jhfUBfIElzeOQrOe13ASbEhF8S9J8HLH
	E76XwQbzjo1vlAtNiZem/T5Bqbz2BR560Fj+RNqNOZRzyEprKWAmiYqkET+ZjlaSnK5+Bq
	J9ZmU68/XAmtfT7KplqqywIF/PGnXR0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797270693;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pMAwP9Y3++Ka8AK0tr8pZJs5vkry6jz69LAJcMzpgBQ=;
	b=foPGfySx3rg9u5zEdF8cc6wuZsI5hohYjx+UCuczUwoBsISSaDM2p8IhCMOrwRTPD2v0bj
	ruObyvDYbzmsyFNG0TWHOjSKQnz6CFUDmjd8XoQhZf/BvPGBzp1y55sLC5lADbLiq/xAoY
	L5tPxSYgpdQjLoIJ6WBUSuoYllYjMbg=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=Dh96aJoe;
	spf=pass (imf20.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797270692;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pMAwP9Y3++Ka8AK0tr8pZJs5vkry6jz69LAJcMzpgBQ=;
	b=Dh96aJoeDvIfy5pBMtFpfV+gvJpUw9xwF2K0Brf45MUR3Mgjl4VsKPmYONicOrfWZ1ItDa
	qOpU9QyTOQbu2gVdAhb4Z0Nh9ZknbEMmdsGJGEnxhulRxm/Vpjer6A8RWsv4kR069YkLlK
	IMMGaAeikwm6lE7/uoCP179wWekFnUE=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-170-XQxM7gJCNUuxTrigOxLowA-1; Mon, 14 Dec 2026 17:51:30 +0000
X-MC-Unique: XQxM7gJCNUuxTrigOxLowA-1
X-Mimecast-MFC-AGG-ID: XQxM7gJCNUuxTrigOxLowA_1797270689
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c554260764aso74379466b.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:51:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270689; x=1797875489;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pMAwP9Y3++Ka8AK0tr8pZJs5vkry6jz69LAJcMzpgBQ=;
        b=VjHN0YjFpK/y42F9jf8g88dwT3ZsC37nRH2m0uCm2JKtsLRiPseeU3ShljanZdaoVu
         sSXmMsd31kb7I+urTfTW7BAURQN94smvxt97+9p9s985Q+qTN2xXxrQJYy/6DeV2d+o1
         al4bdURzyE1X9EkriKElyU8myZP8X8oN1hIgktGvRzKdFYUouUbTykEpHuD5Qq4mZ1uW
         LpXOJaBVJ6EuHMOY/Me1dSGCObgIJS+TBmUyWcNA9qX9iVhH8JWf++VRNvpr/frnrZOp
         CrxTCee1g8tRtgqVKCuSKvEG1uXXr7tp+vYy4gVGEDaTqlZdDp/tFmKkZJ4t2/QO98e8
         8PwQ==
X-Forwarded-Encrypted: i=1; AL+hErEM7QAr+h4fkMNF859icnYTX+MjJE1pRoggD3gfefzMx0P7uls5u/L8RRbcdlTpYNlnCUffOeo5oA==@kvack.org
X-Gm-Message-State: AB4q+uFhkNcjMzouSJBaeR5lFvcAzOeyh9ZS83y1EXQ7WDlP0pubtZzC
	tc5OGBDJnI/NWOcBC2sXybim8LuSk0LyIX4U96TJYbJ9WBgYVA2N2UcrHtY4whvTqsIcShCaetW
	EazRHOQPnpL7sxM0aAJjcFBssZVSerhlhy1D/x6N+ExH+8iUP0g5N
X-Gm-Gg: AZFdTZcdTb5h6Xu4qQE0whExF/PriNguhvFEAb8DZiFFyUk47QBJ0hWrKjqKRTC27kw
	gpjln5nDLZCVLEmD8fz3osidn0cY790u98Je+r7vvoxv0mIIpZ2QJB6FACnYLUY9fLuVbstz8Xn
	FbrwipbxVRzq9l4AYCIp26aDLAW1cLm4cWEnq3UwkwRhTMy7NtXwVrUAIoerv1NK8NeG7YnF5fM
	+uPUeJ/Oao0PDgC4ZB7BRxzq8gX4BpG7/fQ+Yp8bkhnIhChA6drKltzwNBhuWVKC8PwnorLRd7U
	+Q+MCKES8As2LyAy6xFjGKKNa8pnUldJ8IyAvOvLBYk5zr8Tva7fkhRtT+ccTmStFDOmSnkR9hi
	yACApW0G7itanTfrDwvIIZ40UxNAUP27L/rEpUHV/Ww==
X-Received: by 2002:a17:907:3f18:b0:c51:5589:355f with SMTP id a640c23a62f3a-c55f363fa8amr441131566b.5.1797270689144;
        Mon, 14 Dec 2026 09:51:29 -0800 (PST)
X-Received: by 2002:a17:907:3f18:b0:c51:5589:355f with SMTP id a640c23a62f3a-c55f363fa8amr441128266b.5.1797270688478;
        Mon, 14 Dec 2026 09:51:28 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181710esm207629066b.81.2026.12.14.09.51.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:51:27 -0800 (PST)
Date: Mon, 14 Dec 2026 12:51:24 -0500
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
	linux-mm@kvack.org, virtualization@lists.linux.dev
Subject: Re: [PATCH v12 00/11] mm/virtio: skip redundant zeroing of
 host-zeroed reported pages
Message-ID: <20261214125029-mutt-send-email-mst@kernel.org>
References: <cover.1796055726.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <cover.1796055726.git.mst@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: KwbOzlvMeylIqlBWaYVO3pbHoDkmRFO8RGSMLvIuRp8_1797270689
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Stat-Signature: gb6qimm85ewezst7grireqt61hxnuqi5
X-Rspam-User:
X-Rspamd-Queue-Id: 1F9811C000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797270692-726320
X-HE-Meta: U2FsdGVkX19DKgc9tARJHr2XCR/8qXrIxczV+snLEGiO1RhTUVNU1RdetTEwNn0zCZEKVY/FmsREdpVTOiEeZTSzzowSdTXp648pkrDSl7MFeSw3y8ZoTF0IirCPaCL2lJPDqIPz6jkVGnmSYDjdYVAlR1KoFIkdqUChuPguvgQZz8+RPSkbaBJ76MVH9Z+z1RKH33Q/CKRkNEMpidVIh3Aep7fRVUogJCuGaShibmRTXmInknGO9rkQfXbp+EOOqS+I/fd+GnWpJEGbO363UJvh5cGoP2UpfCVLrn+Ynl42Vj5m7yEr5NZazTuuGvcW+AtgvpZvT/G2hm4jbpkIP/y6F2iuHzrjBv74Lt4ic0smntKnZAqNKnpAgTWck8d9PdIIShvstLsQlzfdD0ull+UnlFjPdJofMH6w0ksFH0vJJH7GxFYQ20KlH3bvRi8pxMzeP0593c3Rkgvtb0p4ODP46i0qzVAUQp4VxKPvtoFZrOKi2RKZbzbVesfAOL9un1L8EhXPWd0gz1cmjEejx0saSYbxSqXi9kugknk4OhjCqdaPCowtdDTAO+zRY2aYjqNBN276Gb0Ux8N0rOCpg2EnTNrpR/yd8kkAXNN8XO9jr5CnlYFTbfH2FWuiXst3juUAKHV8TBLnnEyJAigQ0J19t0lG00qskU4KCSDmyahyInUmf7Ba8bh86l0VRW6/tJOmeHMe16FUFqgTnYjupjODRUYST+efagqqddJj5Kouve+lj7wfn+G/xlEAcRfHmH5jfp3+fv/nS9wHDKiwkTwm3JLucDhAUFKs3QBoW/EapIbX7j/LzHkVBaKkXxD7t7VJ5kDp+VUznpSii4NJlt+Du06TNh27s1hA+yRW0hq7Y/E9w/BBH6JdQVoNKz0lp9ijjyVqYf6JBfxTA54jKOnp7K3T8JXiApIMaEtCPrHu6lG6pwYR6HjfVA160w5Zvg3UIJxOSeGMwBg/Z3F
 96QW+KEx
 Vxr3stJtXP6GMnCIE9xEgxtw13BwTwsLkF+tBP0pTuGmWyaAerA61taGkqoraz+W5KY1PnwNDSMkyIShFj4JmEGZm54skfk1EXBqAuHkeqczHZiAc/oOjohzNuImyo3dwenj6cahmJmo2jd+gLEIU1QRcHs8yHbVjPcdAkby/yObv0O6iYDn4R01N012BWKoSYY8Y15PXkG5pQ+h81iLug/a0EnKEWsoNuF8+Y29o5CQ6qOJAw95+8Rv/NCLFBDIERfXWdl+2wD8crlqEfBjzoCRYGdzKA3pF7cWC23JVgXi68p7OLcBda0APgVI83YQ1XtKk69LPYjqsCbMxrNtCmFtUUhGfSg2rsjZiKWEwbFRQXUz53UfitlHdBgyQ8hoppv/d/lqt67ngfpVMz3EP4fDUmEOk/RZM1oWbqwIM6wgRRSBdfkue6jUXf/ADmeqAREfFfHIF78mLI0fwe7Cv0AADOJuPRkPuddAsGAoxKtGOI+dgCe6KZ2PeKZMBLUxTb4BmYGooPEblkJ7uFtmU2XKvCBfDpArAlCdKLZxjuV181g9W4OYVCsHk8pJIufNAvlTBRFlzNl7kc705IZNCouNnxhATRNO7wQsk4qSooU5GNJvAW/7is55bKFvIrnngydtiw71eoeLgDjk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 09:02:39AM -0500, Michael S. Tsirkin wrote:
> 
> Many hosts immediately discard each free page guest reports.
> This means that re-zeroing them in the guest after allocation
> is redundant.

Ugh, looks like the decision to make "minor" tweaks at the
last moment before posting was not so clever (.
Pls ignore will post v13.

> This series lets a page reporting device advertise that its completed
> reports guarantee zero contents. It tracks that state through the buddy
> allocator and uses it to skip clearing freshly allocated user folios.
> 
> The series is based on Linux 7.4-rc3, commit 666539eecdf4d.
> 
> This is the first part of the project. Further hugepage support, along with
> the init_on_free and FPI_ZEROED additions suggested by Matthew Wilcox,
> is left for follow-up work if this series is merged.
> 
> Patches 1-2 add PG_zeroed tracking and the page reporting device's zeroing
> guarantee.
> 
> Patches 3-5 skip redundant zeroing in the PMD THP, order-0 (including
> x86), and mTHP anonymous allocation paths.
> 
> Patch 6 adds VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED to negotiate this
> with host.
> 
> Patch 7 adds a flush parameter with an approximate reporting budget for
> deterministic testing.
> 
> For a 512 MiB anonymous allocation using MADV_POPULATE_WRITE in a 2 GiB,
> one-vCPU KVM guest, ten samples per mode gave:
> 
>   task-clock              feature off          feature on
>   PMD THP                 229.0 +/- 20.0 ms     74.7 +/- 35.8 ms
>   order-0                 336.1 +/-  6.5 ms     99.2 +/- 19.3 ms
> 
> Assisted-by: LLM
> 
> Changes since v11:
> - 4 new patches 
>   virtio_ring: add virtqueue_enable_cb_delayed_max
>   virtio_balloon: submit reported pages as individual buffers
>   hibernation: clear reported free pages before saving the image
>   hibernation: clear zeroed free pages before saving the image
> 
>   to address code review issues. The 1st 3 fix existing issues and have
>   been posted separately, including here for completeness.
> 
> - Fix DEVICE_INIT_REPORTED with page poisoning and init_on_free.
> 
> - Make the flush only accept 1 as a value, avoids integer wrap arounds.
> 
> Changes since v10:
> - Rewritten along the lines suggested by Matthew Wilcox [1].
> 
> [1] https://lore.kernel.org/all/aiePVsiV-w-IZ8A4@casper.infradead.org/
> 
> 
> Michael S. Tsirkin (11):
>   virtio_ring: add virtqueue_enable_cb_delayed_max
>   virtio_balloon: submit reported pages as individual buffers
>   hibernation: clear reported free pages before saving the image
>   mm: add PG_zeroed page flag and buddy merge tracking
>   hibernation: clear zeroed free pages before saving the image
>   mm: page_reporting: support host-zeroed reported pages
>   mm: skip zeroing in vma_alloc_anon_folio_pmd for pre-zeroed pages
>   mm: skip zeroing of pre-zeroed order-0 user pages
>   mm: skip zeroing in alloc_anon_folio for pre-zeroed pages
>   virtio_balloon: add DEVICE_INIT_REPORTED feature
>   mm: page_reporting: add flush parameter
> 
>  drivers/virtio/virtio_balloon.c     |  78 +++++++++++++----
>  drivers/virtio/virtio_ring.c        | 127 ++++++++++++++++++++++++++++
>  include/linux/highmem.h             |  31 ++++++-
>  include/linux/mm.h                  |  29 ++++++-
>  include/linux/page-flags.h          |  15 +++-
>  include/linux/page_reporting.h      |   8 ++
>  include/linux/virtio.h              |   2 +
>  include/uapi/linux/virtio_balloon.h |   1 +
>  kernel/power/snapshot.c             |   6 ++
>  mm/huge_memory.c                    |  11 +--
>  mm/memory.c                         |  10 +--
>  mm/page_alloc.c                     |  43 ++++++++--
>  mm/page_reporting.c                 |  33 ++++++++
>  13 files changed, 347 insertions(+), 47 deletions(-)
> 
> -- 
> MST
> 

