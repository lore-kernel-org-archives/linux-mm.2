Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC557606A32C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FX3JnSt0
Received: by kanga.kvack.org (Postfix)
	id DCB306B00EF; Mon, 14 Dec 2026 09:02:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7C606B05B1; Mon, 14 Dec 2026 09:02:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C6B0D6B05B2; Mon, 14 Dec 2026 09:02:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8F6916B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:02:48 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 02EFCA03D0
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:02:47 +0000 (UTC)
X-FDA: 85542754416.22.C284330
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf22.hostedemail.com (Postfix) with ESMTP id 6782AC0018
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:02:45 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=FX3JnSt0;
	spf=pass (imf22.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797256965;
	b=k3W2twRCwPXNML7Jatf+ODoefg6iWp31oPjfT/j9n2ZvX2AIjM/DvshnHr9bt0x8gbYyRP
	MPS+nRt7x/02syXpZbnhVdOZ4A0ApDWA7GPaaOqcBZKbXdtM0q5XWGUM0bL5KCOWd1fBQ2
	6qgc8m6EzoPJqO34yYK5GtlOu2pijUQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797256965;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=QQNrCLhDNqonQAaWiIVnTJl6W8fYejXbUeaRJVQldMA=;
	b=SpDTnW2Rk5C75Mw7ejf8sCY4zFIwvMODPQFzO/BBNfmVbUjqydBWIRyEqFJZ0HfA3p+6Cj
	mnqJHoHh2S643Xt6Sde8ShXzKOthL3FMeeBGNIaMWFFL7PWJR0GL4asmOse/DZjL/1J0d0
	0eviVZJ67WvetS7YfwAWv4PqGvGGZkU=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=FX3JnSt0;
	spf=pass (imf22.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256964;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=QQNrCLhDNqonQAaWiIVnTJl6W8fYejXbUeaRJVQldMA=;
	b=FX3JnSt0PMzGEx/o1batP2Tw6XAFn+4xBRAQiSUUCn5Vq5K940bQfnF2+BDI0VeuDKlzD6
	lQlum4vMXaEcYf+Hx7CK3TH+GvNfN7YfZsXxVYoztk0N4AFVgp+jCKmjLgt+TYtzIAOEBx
	Xg7e6JZ2zguGG9TA70z8RYe+PfFAM5w=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-290-nPlin6yoNtSZjeBKpzuNXg-1; Mon, 14 Dec 2026 14:02:42 +0000
X-MC-Unique: nPlin6yoNtSZjeBKpzuNXg-1
X-Mimecast-MFC-AGG-ID: nPlin6yoNtSZjeBKpzuNXg_1797256961
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5c3b2498c30so1581708e87.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:02:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256960; x=1797861760;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQNrCLhDNqonQAaWiIVnTJl6W8fYejXbUeaRJVQldMA=;
        b=UEtNQ5wfme5u4UfphdjGVPlSyeKG33WUxXZCfsslzlHFHvw6InyfGE/31eu4toGvAK
         Mw39tCxaTWgjBWLm5IUmHsURSCYplsCFn+B82CsuD/HCpFhmJ3gDHH3TGaHjIEUbyAfv
         5CMHJnARB6AYUpi+Rm3AZcOVWVmZ3lTsn6wKxJ33tqidemk9FwzdJs4hYRa3CCNHTOBp
         fT1xvyhOX9HjZunTDRoChFhCG95cU3cHRBYeymzXNqMvHT6Lky8GKTxqByYJt1WtIg+E
         P+pa7zOvdEEIc++HV8d9MkFrvOs6jibBIujuOEqmMUlO41otshnSvFHNlqVlbxJMVhEQ
         ZALQ==
X-Forwarded-Encrypted: i=1; AL+hErEJV6xN0WP/CWPAgOrS96MU/Ui9o00lkm3pcVbVGSq14r63xGFukCsQWiy+WIBlhsCWUuQAiB4Eyg==@kvack.org
X-Gm-Message-State: AB4q+uG7XyJuVxVAUzRSkvB+8F7G8bycd0apkmrzRqbVnCXk0Iv32UgC
	AiG1XxXAlH6LqPxL4v7Ks3Ur/uGqqczRKZ4ptbu5bHSF/lE6sDj4FgbvnyVRD40DAJnPHQOgu9Q
	v16JhjYtYCeUQaOJsuDZATv0u25fkXjlMtmSAtt3zUnbQg/Nih4qs
X-Gm-Gg: AZFdTZc2G95YMtrTgAdqtg6NiMVrv5++vnty5Ubarl9YIAoSomzAyJ+WAktsD/e113X
	y5qcDfbQzSOglciO9tzYK8tRBF1n+uoaqMbd/ukwO+kKFvKsFVRZVnWpYFESAQ0t49W83Pqnc1k
	sPsTzjwNo/XX1bZysOovuRpkVpu1uGkyE2ebHiP3U8u66Sz9ew5YBwk4DhBuqxn97T2dDUG2Sck
	nVdWQkxgu2lq73izOJxCCIWsvDgKpAAH8JwSwYIS/S3+tUJT6H2oKltIem2J/X8qzCgGnd/XfU3
	qsOsfsrMxbISNoqZVfVc9mdkxWHsvtCNOte0I71PD+zisD0hv/cxZi7QiHMKCUC+Qr/uqgtuiVl
	PZCSeasVcED9M9/WourM/7C+Iv7/PgoR46LVhIYe65w==
X-Received: by 2002:a05:6512:34c1:b0:5b8:f0d9:98cc with SMTP id 2adb3069b0e04-5c52cd4f507mr572545e87.61.1797256960260;
        Mon, 14 Dec 2026 06:02:40 -0800 (PST)
X-Received: by 2002:a05:6512:34c1:b0:5b8:f0d9:98cc with SMTP id 2adb3069b0e04-5c52cd4f507mr572465e87.61.1797256959430;
        Mon, 14 Dec 2026 06:02:39 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d16cf51sm9773734f8f.45.2026.12.14.06.02.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:02:38 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:36 -0500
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
Subject: [PATCH v12 00/11] mm/virtio: skip redundant zeroing of host-zeroed
 reported pages
Message-ID: <cover.1796055726.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: RVVFFpwLLj5TUuI6mZ6Hvb4lKvYXPksnquubLyulwm0_1797256961
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Stat-Signature: 7esmp55n1kj3zxaj1eu8qu4xpmfnfgox
X-Rspam-User:
X-Rspamd-Queue-Id: 6782AC0018
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797256965-83918
X-HE-Meta: U2FsdGVkX18WEipU+i77iQntBh+CIsENIiHPX7vfEekPuFpZ0jv7cTFCD0XQhz05kucYGL8ddxeXjIG3Jz8uzZx7vE5wV5ayHPMG6yWpkwsfrs6g4aFiVubYlOxDZqLlx1gN+qkPehOatDaNg+8v+Awf6EyNGT3pYGwmHuvsWv/vb2Sget9OZUD5RI82NoThm2aJm3S44eks3SDEi8Mvhb1AB1rQ8i2FKtJoY1T61CeodIWAWUBW11alsP3IlltHmExD/A2CHpM97u8vO+qXRWirbWEVmdiAPihe/akbAF0DpWhuY4QzIWDNLqZEiHRsdlzc2Q6YT5xyyOpQvbu7h3zlKW3K2a49fz38ibtZlXHHu0tBpX0BA6cokPakUdUIcLfPzLoavRs2R24hmQHoyfJyBPIVxNjF2VEODkx2kOrcN9+A4pazDvgYLXJT24CmDARWYFiwEldo/9iy6pBlw7Z87KuowfKSX3ZWEYEH30FqynGK6sH3QSJrfmJd3vuC+JRXmfT+fQyIkAxiKjA7Fnob5r0AI3OTThQJUhT58oWdx0ahviLci4bEhFZeOqe6UL4AYEfSB4sq+3XIxrtVMLfoOPPTXKd47jAU3vx0OocmCdW8yHPkKdG65HahrpJikJZkDGhV1YxhcWeEsqGYU6SAYlRDKTpdWSeGRDnHO/hweBNjeYOLIHXpd6C3Og1X4b2T2OpVewc5XlCO5qfuDxHfDqXz8TNlJGCZByG8S4cLP+BqTGzAsfiZulTo8pOgSZT51Vp6AUGc6RxiYLpIQJiIgQYapb2+sc/1QU+bpO+wTK9nfljL+E3abgKQSC12xJ18G8o4pktCC0Su0elXAdwRICv+ELXCPCWLOYrfDnB+3NdQhkjtmpJCMn9sWGDfBpjdDJfr4BPzcdcE71K7HtudVTEXXhkGrHCiVeoNFzCtPHL8ToB0V0xB+vZ2uw4U1BNtsYAMFlwCOySyfCx
 /0XkVY3S
 qnvRTAT/ldLsswSmj0a/8piikePXJhfuJBuu2KeIK03Apqz8arEBzX3v5+qV3b2kOsfH2V9pvOOh2KOBejDx27f41n4UhB39r2p0N7BkaJpMpAnrw1ZDndUzG8D51G8UE1WLtEsiU2mGz8R8HxQnhvP3zqTECi4uw4jwVjS/Q+ldgfT/Pih5+cv241hN4SDtkZ1KxlrLBxxXynOQvzVA7viQ1j/LCSPQgW9zcw5RZdm0WgFNP8vuxOkJD14o+OJuxIav0SbPChPO8dy0JwcRcaZh0nD3YD2YYxSXwdTLH5yKOC9NZyC03+fMuwVZHWr/TJlSdXCZeo9cNfU5WWU638h6oMrtZZlccHCSuu3oFynhvmJZkwHUwaRI1ACrYmsbd4IL3AVphHRrmPJ99+P/vrgymQMYx5LH+FXhYHHN3Jz1mOcHCCgMOKp3JdxJ6gUUq6DCC1CU6wIsVE7FftHukxWGUd6IxjKZLhOpxHzEeYW+SfeBHc9UP/RL33k8G6BkkStCMzt1qrhLZYoS6r03zrK8e+7nOkI6Z8GwaWMLgGBdxqqzcs+tBHifRMiwruPWeVxUAUN1nM5g1M/XTe/fsAmCrU15MDuABUAGaaG0RJsjL6zY7qj/0hyxy/TL1PBOHU8Kl1grROC5hfhlGY3aa/4u3aw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Many hosts immediately discard each free page guest reports.
This means that re-zeroing them in the guest after allocation
is redundant.

This series lets a page reporting device advertise that its completed
reports guarantee zero contents. It tracks that state through the buddy
allocator and uses it to skip clearing freshly allocated user folios.

The series is based on Linux 7.4-rc3, commit 666539eecdf4d.

This is the first part of the project. Further hugepage support, along with
the init_on_free and FPI_ZEROED additions suggested by Matthew Wilcox,
is left for follow-up work if this series is merged.

Patches 1-2 add PG_zeroed tracking and the page reporting device's zeroing
guarantee.

Patches 3-5 skip redundant zeroing in the PMD THP, order-0 (including
x86), and mTHP anonymous allocation paths.

Patch 6 adds VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED to negotiate this
with host.

Patch 7 adds a flush parameter with an approximate reporting budget for
deterministic testing.

For a 512 MiB anonymous allocation using MADV_POPULATE_WRITE in a 2 GiB,
one-vCPU KVM guest, ten samples per mode gave:

  task-clock              feature off          feature on
  PMD THP                 229.0 +/- 20.0 ms     74.7 +/- 35.8 ms
  order-0                 336.1 +/-  6.5 ms     99.2 +/- 19.3 ms

Assisted-by: LLM

Changes since v11:
- 4 new patches 
  virtio_ring: add virtqueue_enable_cb_delayed_max
  virtio_balloon: submit reported pages as individual buffers
  hibernation: clear reported free pages before saving the image
  hibernation: clear zeroed free pages before saving the image

  to address code review issues. The 1st 3 fix existing issues and have
  been posted separately, including here for completeness.

- Fix DEVICE_INIT_REPORTED with page poisoning and init_on_free.

- Make the flush only accept 1 as a value, avoids integer wrap arounds.

Changes since v10:
- Rewritten along the lines suggested by Matthew Wilcox [1].

[1] https://lore.kernel.org/all/aiePVsiV-w-IZ8A4@casper.infradead.org/


Michael S. Tsirkin (11):
  virtio_ring: add virtqueue_enable_cb_delayed_max
  virtio_balloon: submit reported pages as individual buffers
  hibernation: clear reported free pages before saving the image
  mm: add PG_zeroed page flag and buddy merge tracking
  hibernation: clear zeroed free pages before saving the image
  mm: page_reporting: support host-zeroed reported pages
  mm: skip zeroing in vma_alloc_anon_folio_pmd for pre-zeroed pages
  mm: skip zeroing of pre-zeroed order-0 user pages
  mm: skip zeroing in alloc_anon_folio for pre-zeroed pages
  virtio_balloon: add DEVICE_INIT_REPORTED feature
  mm: page_reporting: add flush parameter

 drivers/virtio/virtio_balloon.c     |  78 +++++++++++++----
 drivers/virtio/virtio_ring.c        | 127 ++++++++++++++++++++++++++++
 include/linux/highmem.h             |  31 ++++++-
 include/linux/mm.h                  |  29 ++++++-
 include/linux/page-flags.h          |  15 +++-
 include/linux/page_reporting.h      |   8 ++
 include/linux/virtio.h              |   2 +
 include/uapi/linux/virtio_balloon.h |   1 +
 kernel/power/snapshot.c             |   6 ++
 mm/huge_memory.c                    |  11 +--
 mm/memory.c                         |  10 +--
 mm/page_alloc.c                     |  43 ++++++++--
 mm/page_reporting.c                 |  33 ++++++++
 13 files changed, 347 insertions(+), 47 deletions(-)

-- 
MST


