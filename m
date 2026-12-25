Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83D28606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 21:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tailscale.com header.i=@tailscale.com header.a=rsa-sha256 header.s=google header.b=gkSRKN9N
Received: by kanga.kvack.org (Postfix)
	id 7C4266B00EF; Fri, 25 Dec 2026 16:37:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 79C166B05B0; Fri, 25 Dec 2026 16:37:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 663A36B05B2; Fri, 25 Dec 2026 16:37:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3B36E6B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 16:37:29 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 616A11201C6
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 21:37:27 +0000 (UTC)
X-FDA: 85583816934.18.2FE7619
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	by imf07.hostedemail.com (Postfix) with ESMTP id 5628240003
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 21:37:25 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=tailscale.com header.s=google header.b=gkSRKN9N;
	dmarc=pass (policy=reject) header.from=tailscale.com;
	spf=pass (imf07.hostedemail.com: domain of bradfitz@tailscale.com designates 209.85.215.171 as permitted sender) smtp.mailfrom=bradfitz@tailscale.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798234645;
	b=yohM/FebPjFjlCOOAUYbV2jMzx8YnofxdYMJQT7dcLLq+mBH+W68HUh4JyOTo3+CyNd1FA
	ga/AZ5iubmqj4K9HhuXwQOoOHbV72abzTgXmCxQFxM5MXNWrcamLP0ng69sruhXtAT9Tpi
	dhrllmjXeUliH4JNFrUfMnPGQ/mG+GU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798234645;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=B+DOWlvOIMPWI3qRWNAi+PYEz2LEO7teQnuHAjtFT80=;
	b=0YP1Vt/wza51Gd/Blh3ygKB5P8NIdzH06eiTy+e/xvoM5z+aP3ET3mIWwhF39yeK7wWuwS
	kdZV39FmSnYFJScuHQWSG+3ej7YPvo/J+VcrB+vszJljqApCQAEp8970kLi2Yzwd2fVF16
	mpZGDWnJOkkT5w+AbNlctzTrKwXX9L0=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=tailscale.com header.s=google header.b=gkSRKN9N;
	dmarc=pass (policy=reject) header.from=tailscale.com;
	spf=pass (imf07.hostedemail.com: domain of bradfitz@tailscale.com designates 209.85.215.171 as permitted sender) smtp.mailfrom=bradfitz@tailscale.com
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso1457474a12.3
        for <linux-mm@kvack.org>; Fri, 25 Dec 2026 13:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tailscale.com; s=google; t=1798234644; x=1798839444; darn=kvack.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=B+DOWlvOIMPWI3qRWNAi+PYEz2LEO7teQnuHAjtFT80=;
        b=gkSRKN9Nv7gNX46QAEU5L9ZcAz7mu6tubQIk24GCjkDCQQgJtG8txt9pBvKa2EDPP3
         N0KlBr8X/OVYI+aA2JgshHT5VL3mw6z6qCXrAGeCwtaEelw+/z/4PnaOMQ6x/gJK3ekc
         5NDXZCzM8T03RT9sCC9bRjWoQkFGgkzKyyAGHfXbOu3B6SV1opyZ3AplJpzbW14M2se/
         M/Mujp2JXCYnEAl+1CUGuWXW/0aPuKcjJf4IlBG1Kxn6Mg/po31SVlmir/tL4OjFiOwf
         KulK9kUH5z9aess4fT2ZsqU86TnYo78V4zgionVqQCX3lDMRuYr2lzsSnIcA/PiTgxD2
         GkQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798234644; x=1798839444;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B+DOWlvOIMPWI3qRWNAi+PYEz2LEO7teQnuHAjtFT80=;
        b=tdv4ljSyauwepfFy0ljlZJMZhoj7ZVa8LBGyUH17iYOABncG9sfM00rDT6E7vDZgI2
         K6+/87LidFaPhUmIJov+0rvzg7DRfOMV3/bPE+mmoVKT6RckVWjuUuQP9zMS6kHd/6xf
         CZgrPbBuTm+uZM+8okY1E/C9QWMO1Ez1ul+FhGtyy5Dt1TssFI2Vm21oIwzGzG9Nsq7C
         DAi9XyuTxP6ye9StXjvpqgXHfkb1E59lsBYYsrtFBbI3i9U95KbEei2CJOSi8vZkkEqQ
         y/rJgQLo3XYOZj5M/3roBkbvlz4n8LsuvvIsZMhDgxz9UYaEx6Gh8hDiyzS0zgobvY7q
         uq3Q==
X-Forwarded-Encrypted: i=1; AL+hErEfc8XShECF/bEsYDy3LUV87eQlUNa7Q9cpCkrFN3t0/iM917qh7fO/XhNVbitUEwDvDG3hGl6XSw==@kvack.org
X-Gm-Message-State: AB4q+uF2QdY5xF49UAd/aKDtIouU178s270jc2ADAEFrZe1EtdEqXyvH
	Ph/yiqn7FZKcEKQ21KQK6IuoQ7Q8MASUmsunKb83EfZBlQFpzAY0RsUOYQW8ZrHTUsM=
X-Gm-Gg: AZFdTZfwlB2TrBgkYbx2th/bbcwVV0vnj8XOrO9E1WfyVkn0LX/fSs638TQfJ2FoKuD
	vIiqWgiYKRx2hytzgGtVJZF8uh4YSTEdllsSx62T3PncxUoDPH6cSYCNWIO3s92xtue7e9i3BgK
	sZeZuBueFAWzjyHROUbmWDND62drs9sldfyxPIM5Gm3yMDDgFtiUX7bmhFQ3mc81G91wRHOjIen
	eU0Rk5BvGgqzIx1gFWIbDus6RjYVBQ5on86wWSjVhRHne2/9RenPL2mXHaFbJT7JUeClHLvuwMa
	mnyAqlknh8tc25sH5EI7cGmJ/+j3ZLHUB4rpQIAQJCngFY4w250fk72inQZJiQN0SGAPSCqAx7y
	tJmbLqCDt401KTK75xrU2pyyveSrtyHaYEoUHPaf1TOCwD4mr6ppHKYuddGsVmoTOLTuE19L+YG
	67/RVbOrTXrx+JaSCOwJY9eKJgpHmFiMDi9/xAx4HFZZZqYkCQDU07TMmDnr9VVCXvSS/06MDP0
	ijmiAL7URqoEax+nhWXj7RMttdamegF15SHF8qLneoMTYX5bR5azAqTHDpw8QJe3sA96/qfy0f4
	G82t10Q1lcP/SgPt4Q4C6G7fQt4vWpvFnVSQ3QIo8I854pT9C5ps1UR1rqzpbxS8Tz/EaeI/L+9
	qAONRcZ9rgHX2Ot7K7worV8Bn5NTer4noXYdkMME=
X-Received: by 2002:a17:90b:35d1:b0:3bb:ca6b:1d74 with SMTP id 98e67ed59e1d1-3bbca6b2668mr9032427a91.35.1798234643702;
        Fri, 25 Dec 2026 13:37:23 -0800 (PST)
Received: from smtpclient.apple ([2602:d1:b4cf:c100:e520:4061:4381:a774])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm13716719a91.4.2026.12.25.13.37.22
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 25 Dec 2026 13:37:23 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.4\))
Subject: Re: [PATCH v2 00/40] nitro_enclaves: Add support for Nitro Sandboxes
From: Brad Fitzpatrick <bradfitz@tailscale.com>
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
Date: Fri, 25 Dec 2026 13:37:12 -0800
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Arnd Bergmann <arnd@arndb.de>,
 The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>,
 linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org,
 iommu@lists.linux.dev,
 Paolo Bonzini <pbonzini@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 diapop@amazon.com,
 mancio@amazon.com,
 mknaust@amazon.com,
 nh-open-source@amazon.com,
 kvm@vger.kernel.org,
 virtualization@lists.linux.dev,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <4B8DDBBF-D36F-4489-B5B3-D46AF2D6C7AD@tailscale.com>
References: <cover.1797062402.git.graf@amazon.com>
To: Alexander Graf <graf@amazon.com>
X-Mailer: Apple Mail (2.3864.700.51.1.4)
X-Stat-Signature: 1xcqp8zq68hrmngjjdyw3ibj1mmhyoc6
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 5628240003
X-Rspamd-Server: rspam07
X-HE-Tag: 1798234645-873100
X-HE-Meta: U2FsdGVkX19v1gxS/lK888l31oGAvgDw1uiBZd0HAROP+8WI0tVkHbQvKvDYRHHq39pzz4iXvR3PqlyImxqVYO0ywm8XGaf1F5/mO9X5mwAGsNofGb/eiAGxEzLRIGImf2n6qGuiuKaw9efPoZJf2OvUUr5s9+nEtTFc4vo3POj1343KZ8Kx5AIZdb7cJj0iZoajuysDhwPVFY9mHCPLk7SuvL3tY9mQvRVdSv8zfvY1l0wqJW6q0WR9/u7ZHlz/2LcHfZMyVnz7IiPu8lokBwbtQ/ukIGyY9pwK21igIlwEaNJckxIQ+OKeS/euYZA3v2GKq6KU56zMUjdHaIjthAw09Kmk8RNwnNdcRztH+RtmhzjZ/zA2xq/IVAYd8RdxXb1x3cydee55MJN9RsBwH51//UuK2TgIT0ahVLiix4zaQeULh/0UTajL776Ddmuk6viipptMh9QRAsydmveAXqql1FyBk7lIni0lE0ZhEyVsPD98C5QA4zrCgPjGRaO7awf0rHmCPIusFqpP+oGWjhPgz0svnyuEFIq9mW5QEwVVX+hDlflezIhYqrC+xruBRoHvIhi7wY2GL2B2A6Ws3YXty1CGxp3US+BxliC8mFu4cZmDJkcI604PFzyxwmTKJBNV8M2+5HaaN/CuBpp9AWlDOeKAYNTarY1Oeyt75dVJOgJBlGUu0m+YMpzRzCMiIDHB+G3Yt8LkgFjUXXtLGufk0C2gSnMETmzJdPuIZj2HxUl1Og+q9pryTa2/HttsRMcofrbFWAybjb5iZaXI5+yUrtXG/EcQTk+94rW5VSeFbuFyzFe+hJmrCl1rPLq0yaI+hLYSCo8DRkbJ/DNNnvHG+IDGV27Nf/IjjuD97ts5tnBSBr+jz+uviUjSMVlhgigCs5ECyn4bf5s41rtUuqicYeWeXB6EjqASsyG3qQwDiMOf967BoGZPJOVF6LV4R5TEeeuLQOOlzNTu57D
 aEK8jDDD
 XmmVDFcn3X45R9naKhExSKJAu3v7lSpsTHPyQ04VLXBgdemxa4yZUanHSDvl4MgkVBPjGp1UIEnhBftFzUzXCT4TJRKBud3aoQre1pbqW7s8wm5kD2nnSXndfzHfvHWE0DHRv+gTpCFiskFoMFbKZinYPpjh3XNXKLTGdfTZptnYgW/EW3QaRjSm47wVAhDg+5VAorbJGvsOjlufq1KkPmu/2xLVlxVrMACqHxo7P/Glxu7uwJZlTceJ0Uur9oB181ZBlTkW66nMjSmxCU8SU8X5zQJ5JOt6obuiqLrFPa/NM1aD0JXfVml/VRf9HUpXbnrhaLLR1zR5yHyrh5Pu25PtP8JZlgaKwsceVjEfxB2f7r302VYTliX2uGnNx97ihTEcitBQGLuF2Sx9NQIpGDfQHWzufvrBzqV5k0wiIJiTH1SeCA8nR5xSPd92VDvb6oYAGsy/xvSjMkRcMFZUnqNKioXGW/nYx/xztPwzRVfH4kcPJr/dIfYojSB/OIBU/Kc2HMQLMxxH3E23kZPVlqT/eFaJyilO/zQ8JgHQolvrMM73V6phVjQJQfUZ4zyB1Hj4lXdxB8J096FGpnw6iuzjc6gRh1f3gFwfNQ+FNPbM7GAR4L10yqxQYDYke6Lth1kBazfZMdusxcQsSyEJHnKt8+rhixB0CUybmlc4aIHREb9LcQmImvuX12HIPuiEl069DXMYCJufGds+PdoFYIuGard+yWzIPrkvbjy3Hw28uorJGTjHeWouJhlKq4umUwLdbJh6qgn0RypVWPPF28RyM3xTqZlyMZqZ7HINDXXH24WUabO+KvgTj3fQtJACyiQvl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alex,

Exciting stuff! We hacked up our internal VMM used for CI jobs to use
this (instead of nested virt on m8i instances) for a dozen different
OSes and we're loving the speed-up by avoiding nested virt.

Some feedback: (much of it was found by an AI agent, and I tried to
remove 90% of its useless and awkward wording, but some likely
survived, sorry)

1) NE_ALLOC_MEMORY zeroes everything twice, and serially (6/40)

On a kernel with CONFIG_INIT_ON_ALLOC_DEFAULT_ON=3Dy (the Ubuntu config =
we
used), cma_alloc() -> alloc_contig_frozen_range() ->
split_free_frozen_pages() -> post_alloc_hook() has already cleared the
pages. ne_alloc_memory_ioctl() then clears them again with
ne_walk_run(ne_zero_span). The comment about residual data from earlier
movable use is only true when init_on_alloc is off.

The first clear also serializes. It runs inside cma_alloc() under
cma->alloc_mutex (and under ne_contig_search_mutex). With cma=3D or
numa_cma=3D there is one area per node, so every enclave allocation on =
the
host queues behind whichever one is currently being cleared.

On a 24 GiB CI runner VM on an m8i.4xlarge (nokaslr cma=3D32G),
NE_ALLOC_MEMORY(SHARED, nid 0) takes:

                                       1 ioctl  16 threads
  init_on_alloc=3D1, v2 as posted         4.44 s     2.48 s  (0.185 =
s/GiB)
  init_on_alloc=3D0, v2 as posted         2.25 s     0.45 s  (0.019 =
s/GiB)

We also measured the split directly on an m5.2xlarge (6 GiB, cma=3D8G) =
by
rebuilding the series with two runtime knobs on top:
 - zero_skip_inited skips the driver's clear when post_alloc_hook() did
   it: want_init_on_alloc(GFP_KERNEL) && !want_init_on_free().
 - zero_workers clears an allocation's runs with N system_unbound_wq
   workers.

                                        1 ioctl  6 threads
  init_on_alloc=3D1, v2 as posted       1.83-1.99s    1.09s  (0.32 =
s/GiB)
  init_on_alloc=3D1, skip 2nd clear         0.93s    0.93s  (0.16 s/GiB)
  init_on_alloc=3D1, 2nd clear 8 wkrs       1.18s    1.09s
  init_on_alloc=3D0, v2 as posted           0.92s    0.27s
  init_on_alloc=3D0, clear on 4 wkrs    0.26-0.33s    0.25s  (0.05 =
s/GiB)
  init_on_alloc=3D0, clear on 8 wkrs        0.28s    0.24s

Some takeaways (both self-contained in ne_misc_dev.c, no mm/ changes):
 - Skipping the driver's redundant second clear when
   want_init_on_alloc(GFP_KERNEL) && !want_init_on_free() is a one-line
   predicate and halves the cost on init_on_alloc=3D1 kernels (the
   remaining clear is post_alloc_hook()'s under cma->alloc_mutex).
 - When init_on_alloc is off (upstream defconfig, or sandbox hosts
   booted with init_on_alloc=3D0), cma_alloc() itself is essentially =
free
   and all of the cost is the driver's clear outside the locks. Clearing
   across system_unbound_wq workers lets a single NE_ALLOC_MEMORY ioctl
   hit memory bandwidth (~53 GB/s on m8i DDR5, 0.45 s for 24 GiB) and
   return one fd without VMMs having to split allocations across threads
   and stitch mappings with MAP_FIXED.

It shows up directly in VM startup time: on m8i.4xlarge, a 14-vCPU /
24 GiB Linux guest goes from about 5 seconds to 1 second until the
guest is up and running.

2) Device config: 64 bytes, and no driver writes

max_config_size is 64 (NE_GET_CAPS, and the device_config[64] array in
ne_add_device_args, 24/40). virtio-input's config is 136 bytes and
depends on the driver writing select/subsel and then reading back the
union. The hypervisor serves a static config and doesn't forward config
writes, so neither Linux nor Windows virtio-input drivers can
initialize. NE_UPDATE_DEVICE_CONFIG (39/40) covers device -> driver
updates only. Could the UAPI leave room for a config-write
notification: an eventfd bound like the info notify index, plus a way
to read the written bytes and answer? That way the parent can emulate
devices whose config is request/response, and a larger max_config_size
would fit virtio-input and other devices with bigger config spaces.
We'd like keyboard/tablet input for interactive desktop guests
(virtio-gpu already works), which is what's driving this.

3) Hypervisor behavior that shows up as guest bugs

These aren't driver issues, but a VMM author hits them through this
interface, and documenting them in ne_overview.rst (or relaxing them on
the hypervisor side where easy) would help:

 - 8-byte MMIO writes to virtio_pci_common_cfg (queue_desc, queue_avail,
   queue_used) terminate the sandbox. Virtio 1.0 section 4.1.3.1 permits
   64-bit accesses to 64-bit le64 fields; some of our guest OSes issue
   64-bit MOVQ stores there and die until patched to use two 32-bit
   writes.
 - Every NE_ADD_DEVICE function reports PCI class 07:80:00
   (Communication controller) regardless of its Virtio device ID. Guests
   whose boot-disk or network scan filters by PCI base class (0x01 /
   0x02) before driver attach skip virtio-blk/scsi/net.
 - Each queue raises a fixed MSI-X entry (the ne_vq_info msix_entry),
   whatever the guest writes to queue_msix_vector. Guests that share one
   vector across queues (such as OpenBSD) lose interrupts. On Windows,
   virtio-win caps virtio-serial at 2 MSI-X messages, and host->guest
   data never arrives; we suspect the same cause.
 - Writing queue_select >=3D num_queues doesn't yield queue_size 0; the
   previous queue stays selected. Drivers that probe for the number of
   queues end up overwriting a real queue's ring addresses.
 - The legacy 8259 doesn't deliver interrupts. That's fine for UEFI
   guests, but an OS that uses it before switching to the IOAPIC gets no
   clock.
 - hypervisor_matched_flags reports 0x3fc0 here, i.e. bits 10 and 12 as
   well, which the UAPI doesn't name.

4) Smaller things

 - Guest RAM hot-add: NE_ADD_MEMORY_REGION is init-state only. For
   hibernated guests, resume requires the original RAM size, so being
   able to add RAM later would let one image serve several VM shapes.
   We understand this is likely a hypervisor feature first.
 - Mapping a SHARED allocation 2 MiB-aligned is left to the VMM (we
   reserve and trim). A sentence in the docs on whether alignment =
matters
   for the mapping, as opposed to the allocation, would save the next =
VMM
   author a round trip.

In any case, we're loving this new AWS feature. Thanks!

Tested-by: Brad Fitzpatrick <bradfitz@tailscale.com>

Brad


> On Dec 16, 2026, at 1:54=E2=80=AFAM, Alexander Graf <graf@amazon.com> =
wrote:
>=20
> Nitro Sandboxes [1] are a new EC2 feature that build on top of the
> technical foundations of Nitro Enclaves - an EC2 feature that allows
> you to spawn a virtio-vsock-only VM sibling constructed out of =
resources
> donated by the VM you execute in.
>=20
> Nitro Sandboxes build on that concept and the same hypervisor =
interface,
> but add the ability to implement virtio devices in the parent, run =
vCPUs
> oversubscribed, add device hotplug support and allow to spawn a =
sandbox
> without attestation, but shared memory. They also boot a full EC2-like =
VM
> that runs with a UEFI stack and executes the EIF-wrapped kernel as =
UEFI
> executable.
>=20
> In combination, Nitro Sandboxes provide a way to create a confidential
> compute VM for almost all workloads, but without the biggest gaps that
> other confidential compute offerings have: The parent has no timing
> control and the parent also has no control over the base device model,
> such as timers, PCIe, UART, etc. All base devices are implemented in
> Nitro.
>=20
> This series adds parent-side support for Nitro Sandboxes to the
> nitro_enclaves driver.
>=20
> This supports adds a few non-obvious technical foundations:
>=20
> guest_memfd like CMA allocator - With Nitro Enclaves, memory came from
> hugetlbfs and user space maintained visibility into it. That led to a
> few problems. With this new enablement, we add a guest_memfd like
> allocator that seeds from CMA, allows the parent to seed the EIF =
before
> hand-over and then loses any mechanism to access donated memory. =
Thanks
> to CMA, it also provides much larger contiguous chunks than 2M huge =
pages.
>=20
> Virtio notifications - To implement virtio in the parent, we need to
> handle notifications in both directions. Parent to sandbox goes =
through
> a BAR write; sandbox to parent through multiplexed IRQs. We provide
> eventfd support in both directions, which also enables vhost support.
>=20
> NUMA - With Nitro Sandboxes, NUMA became a first class citizen and all
> APIs now support NUMA targeting.
>=20
> Memory Donations - Every sandbox requires hypervisor memory. To allow
> for a larger scale of sandboxes you can run, we add a way to donate
> memory from the parent to the hypervisor. The user visible effect of
> that is that there is a slot limit sysfs file which you can increase.
> On write, we allocate physically contiguous CMA memory and donate it.
>=20
> This series depends on v3 of "nitro_enclaves: Fix enclave release, =
command
> retries and the CPU pool", which I posted earlier at
> https://lore.kernel.org/r/cover.1797062400.git.graf@amazon.com
>=20
> I used Kiro, an AI coding assistant running Claude Opus and GPT =
models,
> to draft the initial code and patch descritptions.
>=20
> I validated all new functionality on x86_64 and arm64 as well as =
ensured
> that Nitro Enclaves are still fully functional after this patch =
series.
>=20
> [1] =
https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/amazon-ec2-nitro-sandb=
oxes.html
>=20
> Alex
>=20
> Changes in v2:
>=20
>  - Rebase onto v7.4-rc6
>  - Allow NE_ALLOC_MEMORY on a running enclave
>  - Say "flags" instead of "flag word" in the uapi header
>  - Rebase onto the reworked CPU pool fixes (Sashiko)
>  - Say the slot pool granule size in the donation patch
>  - Charge NE_ALLOC_MEMORY to the user instead of to the mm
>  - Copy from user space before taking a lock the event worker waits =
for
>  - Show slot_pool only on a device with a slot pool, and make limit =
root
>    only
>  - Refuse NE_SET_INFO_PAGE, NE_ADD_DEVICE and NE_UPDATE_DEVICE_CONFIG =
on a
>    slot without NE_ENCLAVE_PCIE_MODE
>=20
> v1: https://lore.kernel.org/r/cover.1794300002.git.graf@amazon.com
>=20
> Alexander Graf (40):
>  nitro_enclaves: Allow the CPU pool to span NUMA nodes
>  nitro_enclaves: Add NE_ADD_ANY_VCPU
>  nitro_enclaves: Expose CPU pool state under sysfs
>  nitro_enclaves: Document multi-NUMA CPU pools
>  dma-contiguous: add dma_get_numa_cma_area() accessor
>  nitro_enclaves: Add NE_ALLOC_MEMORY ioctl
>  nitro_enclaves: Add NE_MEMORY_SHARED
>  nitro_enclaves: Add NE_ADD_MEMORY_REGION
>  nitro_enclaves: Document the memory pool
>  nitro_enclaves: Add NE_CREATE_VM2 with a launch flag word
>  nitro_enclaves: Add NE_ENCLAVE_PCIE_MODE launch flag
>  nitro_enclaves: Name the device's error codes in the UAPI header
>  nitro_enclaves: Log a reached device limit at info level
>  nitro_enclaves: Add NE_SET_INFO_PAGE
>  nitro_enclaves: Document the info page in the memory pool
>  nitro_enclaves: Turn the command reply into a per-command union
>  nitro_enclaves: Add the slot pool donation commands
>  nitro_enclaves: Donate memory for the slot pool
>  nitro_enclaves: Add the slot pool growth commands
>  nitro_enclaves: Add a helper to grow the slot pool
>  nitro_enclaves: Document the slot pool
>  nitro_enclaves: Expose slot pool state under sysfs
>  nitro_enclaves: Add the device add command
>  nitro_enclaves: Add NE_ADD_DEVICE
>  nitro_enclaves: Read the interrupt multiplexer geometry at probe
>  nitro_enclaves: Donate a bitmap page per multiplexed vector
>  nitro_enclaves: Dispatch multiplexed interrupts to per-queue bindings
>  nitro_enclaves: Add NE_SET_NOTIFY_EVENTFD
>  nitro_enclaves: Report the device's info notification
>  nitro_enclaves: Count multiplexed interrupts under debugfs
>  nitro_enclaves: Map the doorbell window at probe
>  nitro_enclaves: Add NE_SET_VRING_CALL
>  nitro_enclaves: Assert the layout of the ioctl argument structs
>  nitro_enclaves: Pass on the Nitro Sandbox launch flags
>  nitro_enclaves: Add NE_ENCLAVE_DIRECT_MODE
>  nitro_enclaves: Add NE_ENCLAVE_PCIE_HOTPLUG_MODE
>  nitro_enclaves: Add NE_ENCLAVE_CPU_OVERCOMMIT_MODE
>  nitro_enclaves: Add NE_GET_CAPS
>  nitro_enclaves: Add NE_UPDATE_DEVICE_CONFIG
>  nitro_enclaves: Document the driver side of Nitro Sandboxes
>=20
> .../sysfs-devices-virtual-misc-nitro_enclaves |  235 +
> Documentation/virt/ne_overview.rst            |  256 +-
> MAINTAINERS                                   |    1 +
> drivers/virt/nitro_enclaves/Kconfig           |    3 +
> drivers/virt/nitro_enclaves/ne_misc_dev.c     | 5071 +++++++++++++++--
> drivers/virt/nitro_enclaves/ne_misc_dev.h     |  206 +-
> .../virt/nitro_enclaves/ne_misc_dev_test.c    |   22 +
> drivers/virt/nitro_enclaves/ne_pci_dev.c      | 1600 +++++-
> drivers/virt/nitro_enclaves/ne_pci_dev.h      |  599 +-
> include/linux/dma-map-ops.h                   |    7 +
> include/linux/sched/user.h                    |    2 +-
> include/uapi/linux/nitro_enclaves.h           | 1184 +++-
> kernel/dma/contiguous.c                       |   36 +
> samples/nitro_enclaves/ne_ioctl_sample.c      |   10 +-
> 14 files changed, 8546 insertions(+), 686 deletions(-)
> create mode 100644 =
Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves
>=20
>=20
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> prerequisite-patch-id: 258b8c18168db49aacbda5156e33978b539666ab
> prerequisite-patch-id: 542b3d78fda912095b75a49becd1b93109befdbc
> prerequisite-patch-id: d7dba80cf6cdbf80d26679dffff1d65cfb3792ac
> prerequisite-patch-id: 318368e966c1925652b7976948f435d42b87c72f
> prerequisite-patch-id: eb35b5d713e7f50f6d1d02310c9afe10b1628fc6
> prerequisite-patch-id: 39a95bffd55d3e0bd5a182da5693a56feb3458de
> prerequisite-patch-id: 3e5dd7616829c0abbb67e96bb0a85e70d2ffa595
> prerequisite-patch-id: 759b5920f842d70e675770608d9088639c10559e
> prerequisite-patch-id: 99c6606e7b7703701a4eb6f3143d5594e148ec62
> prerequisite-patch-id: 9ddb5b971ed5bc15b8d3299b2d8a1be6a02e8263
> prerequisite-patch-id: e9cc48b0a3df828a115fbca1614cb9e0db1739ea
> prerequisite-patch-id: cd88e7e7f3fc9f53d05c980425b3a4495bf2a4be
> prerequisite-patch-id: a0c3a56907acac2297c800209faa2849a8df0e48
> prerequisite-patch-id: 5b5b5f137ac6385c24e6fe7e4a3a0aafe2194e19
> prerequisite-patch-id: ddda591788e29d6e811920b733ff00e7064bb806
> prerequisite-patch-id: b94dfc8bb1039740d88a30535445bb7b3dd1fe74
> prerequisite-patch-id: 35f5f0582930d62f9976cfc2dbb093e98d99b632
> prerequisite-patch-id: 883f545a287b207705785ae2b7043dc17c6b83ab
> prerequisite-patch-id: 9085d4b799e82556e746b9804f2cb6330edc6953
> prerequisite-patch-id: ea86014bb784ac8a8e69a1ccc60cbbcbdb412f13
> prerequisite-patch-id: 63dff43da52934a6e6f5e65c3e235a7114b6b4dc
> prerequisite-patch-id: 6474ee2f62b79962a32f166348518d172cfcb938
> prerequisite-patch-id: f53ee22764b5f13708cacd3e48a59a82d71a270c
> --=20
> 2.47.1
>=20


