Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E8BE606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 16:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7VNx4LQ
Received: by kanga.kvack.org (Postfix)
	id 353CB6B05DF; Mon,  7 Dec 2026 11:22:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 32CB86B05E3; Mon,  7 Dec 2026 11:22:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2413B6B05FE; Mon,  7 Dec 2026 11:22:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EECF56B05DF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:22:14 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8D6FB1C439C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:22:14 +0000 (UTC)
X-FDA: 85517704188.05.3261E64
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	by imf18.hostedemail.com (Postfix) with ESMTP id 9BF4F1C0012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:22:12 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=v7VNx4LQ;
	spf=pass (imf18.hostedemail.com: domain of zhangbo0325@gmail.com designates 209.85.210.176 as permitted sender) smtp.mailfrom=zhangbo0325@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796660532;
	b=n3CsQDnLvDfoRiAEathb7iIzlevYT8/IkIWR7I2txMbSe1QT9kGZX6UsCs/fk0Poq3hOZ1
	vELhKzxJFx9alHUcxtLFIClvz8T+FqUZLH/qWPsy3rmYVtbZaozDWG6PJC4YR8knwVxLP3
	93phzpbPTVsB9wNeyw+2d2QdKyuy3UA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796660532;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tnFOGKfyYRfdALWtaE+WUef2SCBipzrJOo4fYNogUKw=;
	b=hdVBeVlXcmeoLDEwcdJpMGlyazkfUfdG9Fu8rZSVj/6wXz7utXN3+fMujS6eZbb286ujpy
	8hE+pp3qLsR6Rq+YaR32gbv6IFoQ7/k2Vft47coTJQu2mDpWU6P9fetN4kRFlPEP+9xG3s
	rr4pndUbg87Hk+40/IazPMdiFqH2OBs=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=v7VNx4LQ;
	spf=pass (imf18.hostedemail.com: domain of zhangbo0325@gmail.com designates 209.85.210.176 as permitted sender) smtp.mailfrom=zhangbo0325@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8dff56e9033so1019849b3a.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 08:22:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660531; x=1797265331; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tnFOGKfyYRfdALWtaE+WUef2SCBipzrJOo4fYNogUKw=;
        b=v7VNx4LQ70Lf1YnQ0e8UHuJU+x+j5Wd8qErxU3LpcSKeY35SXXh15jbSKHXkZOPpBh
         9yp/GTIts9LW7nNefMzWtg389Cmxhdb2VsSvtSavF/hbbPrDjETcksfPwWlREKUXUfAn
         6Sn/GIdTE8uMWf4l2U9vJj6LIz1Smd9WYRokqawK/j6uRoMsOAdxA5zaaaTFidgH0t/f
         1aFSarUwFo1o3zKV0jZKQ3wKMdugAqr+1xWX6c+OoIulP4ZsnXVgtvL8qB3US3UarB7l
         kLVrbv2XUlO6YZlMtTyy0xTBq0xfp8/x5lQqE3vk3E3mfabOf1+4BtEWqhV4g4wers3a
         +yVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660531; x=1797265331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tnFOGKfyYRfdALWtaE+WUef2SCBipzrJOo4fYNogUKw=;
        b=LiA4zXxUZTw1JPR+uDB2Zb6mo6QOODBRYPiF5Gg5726ItqCq1IsJUdMfulWpRwRRlc
         1wncES6QDehCUK7NNWBV+NFUYeSPWDtqYnWmUhPLjaQecwEEZt90rGKIEdwDsqv12DNl
         Uz/HaJI57ZEf7GdLcMvbU6ombt6ZG4o2hUWMoPHZ0ggkmuV1Qvu8X0GnO5IDyy5bThJu
         YRvfX4RDL17XijzWvQqG4ZYUUIKhIrRG2LZPQBsW0OM6Ze6ymJLL1tJOIUrgTiJCqXDK
         VdVzm/weXkhMPIKDxyGj8SHctMWETWJ70Z04SlhQHiZUGTxV2q9jpjFRbTYZgBi2BxAB
         34mA==
X-Forwarded-Encrypted: i=1; AL+hErFbz5Hz2DgOvBVGV8wFtjXKnflb3tZhnsiAnNipvWCxvInOVSQLCMyLs3P9EEQr7MOZ5MaKqNRQrg==@kvack.org
X-Gm-Message-State: AB4q+uHBMul0qqKU1yzNrh2qPiboFFitPU1tN+liKJD6wa0l1ro7pMLx
	zI4jhZgIut4vNsN16FOjbEzBgDOUOyuKagXniPpTxP+ZBnDjwAaWWe/H
X-Gm-Gg: AZFdTZd5X4b5QdiV0Ih/bDt/YTIRLZN39dmnrKoYZFsCtfz1K18ODES23a31SCusnju
	HIZhCQvcm/vze+q6CL9Ffc7C5m5yCsia3Q0wVwxbtbXFmqrKf7HrpljZK74mLQ+Pm7ZXdqOs6aQ
	VWXlJQfICvYB/6g31PFI7NXdqb+balaTXAMjFrrEyplNZWsZk6+jzEbKEhyvF6So31ldMfoHPMp
	VCApd1F/ZFBPaqILjENiQIdenS9+pahOPG31Q5SfHVY6bnTccUIsDUqc1vvQx9P9avfBMd3/LZQ
	moZxfojyLT7T18pldbFr67tl+ZxSiDA40TpG5N1zc6YldBnPX+eIVKLxPCOcPa6a4ZVZXEGOqap
	crVxleUqPaVLEA6cm2eD34GbW4nGNjkHHn4a90vj+uMUMCgkcJHsy0oqB2ReSV3bfr1zrhwo9QG
	Iy6aUoxdyNtaGBsRrCSpPwGaRg36QLSHeRt6JVUAPakgnmZsKV4Xk5FgCRx439hxz/XUSXaxrax
	PYnt+2Qtl7fmhCJSBnTntuO3Dw6+aPB63UiD0CSQ304ndOzEO2/GGGq5rkNv1jDJETN+5QwrKKW
	vrurc8hhIESFTDXIYQNAnGDkv37Bxm1Bh0mygKCpaibQu7A=
X-Received: by 2002:a17:90a:da83:b0:3b0:9bfa:72b1 with SMTP id 98e67ed59e1d1-3b5e06db497mr10186384a91.49.1796660531066;
        Mon, 07 Dec 2026 08:22:11 -0800 (PST)
Received: from zhangbo56-PC.mioffice.cn ([43.224.245.235])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f1fe2e9sm6344628b3a.6.2026.12.07.08.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:22:10 -0800 (PST)
From: Bo Zhang <zhangbo0325@gmail.com>
X-Google-Original-From: Bo Zhang <zhangbo56@xiaomi.com>
To: zhaonanzhe@xiaomi.com
Cc: sashiko-reviews@lists.linux.dev,
	akpm@linux-foundation.org,
	axboe@kernel.dk,
	senozhatsky@chromium.org,
	minchan@kernel.org,
	kasong@tencent.com,
	hannes@cmpxchg.org,
	nphamcs@gmail.com,
	usama.arif@linux.dev,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	chrisl@kernel.org,
	david@kernel.org,
	ying.huang@intel.com,
	surenb@google.com,
	ryan.roberts@arm.com,
	kanchana.p.sridhar@intel.com,
	wajdi.k.feghali@intel.com,
	bala.seshasayee@linux.intel.com,
	terrelln@fb.com,
	baohua@kernel.org,
	zhengtangquan@oppo.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RESEND RFC PATCH v5 2/4] zram: support compression at the granularity of multi-pages
Date: Tue,  8 Dec 2026 00:22:02 +0800
Message-Id: <20261207162202.3365997-1-zhangbo56@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205023024.3718932-3-zhaonanzhe@xiaomi.com>
References: <20261205023024.3718932-3-zhaonanzhe@xiaomi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9BF4F1C0012
X-Rspam-User:
X-Stat-Signature: qdye8qyt3fr3yjkgzmfbmdz495piq8cf
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796660532-180380
X-HE-Meta: U2FsdGVkX1/vwUAL2co7IVyrqFFMrp5mV5d9mYI7g6ieCh50k5SqbalqrYHMFUubOYIz6fJbEeXi6S4MajKDdIZll6/hViRLrtUzeVmSs+Mjh0Br87xRjMuXdm/GAG4rwQpLWRDx/fTfEwIpbQIPKGSPiGy06gAyp0RiEFMUFxp5kW/nSFE9yltJy3/GLSW6YJwez7IKME2oIzILeVO1xscErHs4jCLi2+moonvMPgSG0OUAArLwTOUKaqaywnfwHEXFO0tiaCXTjMqXLwK5sJtW2epFZCFSIIpqFcd9VP4s1RVpxDi3ct3XPvo/GBOW9T8CfS1PDv0JvQJubVqDhi/ctzcFF/tFtjYMN9kiVQE+a2u7O9gnt+Yk/BFtgTnWnRUfFIVglO64J8N3XDZfM8XeiCqH9lSq040tKKn675dlQIKZlYc+GjczlTKgKQf0PI8ui9nIk1bl25zi5dj8FWqwV3BE5C6mOGIi/FQrmCs8ediQFp1n8iZOd+9UlSZR23jFqMHhUDRNyWxhiAl28fMHHOIHOK+LRLv7uvafBCiL0M5lwg7Zs/yA0lCJlKoXGniWAle5/F79zfaaSQZy03Vm55oG15tRmMpaXwVjV0l376O7Tn6rjT7edKnE+02qXhDuHUPsjkQR+kc+bx1QM8xczJOunW/AICfOBj4BbbPAkdt93F42MyO9kviLajCL++moncR4iRQafUGdwG8wksP+F6lU22tRsUTp/xZ00vVzWGtpOuojqyekRn1MH4tVyDYzlvTWwPA1OBEOuGfn7a5J3xhgJWGrQutKguh/yarmcN/4qXjkexMLrThoi0/T+KaFDpgCdqzg1OskBXEDzqGInMYh+fUnURG/VSPz9tF6S85MPxdwmYhnS/oJZi4VeKGbpzn1C6RPdMC2wuF+Ksf5HkZ/wg1O2W5lbFsnAV1WKcSK5RE6ryTlxQB52NUXnmtjlW3IQLQqJDVCXl6
 XY4AUGXh
 M6WMgi8BzSAeI91Xr2/T4Xau1jPVo8df59RKWNTBTW1UwUzfwUeBxIvHuorlt+hK5opTnk3HB23CVK/wjkjdpXUIIUcVNkANMDGq5Q25KwSdDVT5l/1XIgDGyc48axQvlfMJXuHWJE9nJnzltvZi8RMJdIRB7C4c23qF3iFMjjgP3LO7dgPDNisjOmSSfNRCdwYvoQhKnASbeAfqF2zkHSsQYqFAmQql8hLD7QUPfb8gs2Ag8mBew2r5sAIw9HqmEVpnXUcz58cFnNwOHaWHHKoriIpwQ7vSrC+MQnmjjxsUay2/xQeIvVXsBOn4NLoiVJPukd3Co6HkZ18CX1mobFeLuhvjBYto9qRrpH4aZLq7ISq99yM1JW7AwIx2TL8FayFXiuOu/L+tOMzwZfa4pJ9OV7LOuoIIyaX/5FuqdQw2rx/fXA63hq5ymFPBY472bv4+AC0ZaUitM9hB2qVr2wGCQVhrlDUxSMpfIbA5T53u/yGFGjeC7WA7M0XlC/45nrKuINkN3PtuOjhpywgH4Of2IITPBX9Is2talKVnhJPZzXZNOZLAtwUn/vwvo9nwKZfEGemgj155NBR5oz5ZWfLa5saBK+egaq19RxcpU11JRCp7S/v2Z/8zL2Z2njzv0oMnF5+BjxTEZPIBghNRsew0K98par0F+sc3X6+1IXzd3slgdYAmJlQ30/YmDfo9K2HXf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replying to the sashiko review of this patch, which did not reach the
list. The quoted text below is from that review.

> Can non-atomic updates to tail slots' attr.flags corrupt ZRAM_ENTRY_LOCK_BIT
> and deadlock wait_on_bit_lock()?
> In struct zram_table_entry, __lock and attr.flags alias the same word, so
> slot_lock() uses atomic bitops while set_slot_flag() and clear_slot_flag()
> do non-atomic read-modify-write on attr.flags.  set_slots_multi_pages(),
> slot_free(), zram_bvec_write_multi_pages_partial(), and
> zram_slot_free_notify() modify tail slots while holding only the head lock,
> while mark_slots_idle(), zram_block_state_show(), and single-page I/O paths
> lock tail slots directly:
[ ... ]
> In addition, slot_free() clears ZRAM_COMP_MULTI_PAGES on all slots before
> calling __slot_free(zram, index + i, 1) on tail slots without holding
> slot_lock(zram, index + i), allowing a concurrent single-page caller to
> race with zs_free() and cause a use-after-free or double free.

Agreed on both points. The slot lock bit lives in attr.flags, and the
existing code relies on a slot's flags being modified only under that
slot's own lock. The patch modifies tail slots' flags under the head lock
only, while other paths lock tail slots directly.

Taking every slot lock in the group would be cumbersome. Nanzhe, I suggest
a different lock scheme: always lock the group's head slot, computed only
from the index (index & ~(ZCOMP_MULTI_PAGES_NR - 1)), for every slot access
whether or not it is currently part of a multi-page object. The head table
entry always exists, so this works even if the head slot holds no data.
Then:

 1. all flags of a group are modified under one lock, and the tail slots'
    lock bits are never used, so this issue goes away;
 2. the lock no longer depends on reading flags first, so the
    "hint, lock, recheck, -EAGAIN" dance can be dropped.

The cost is that single-page accesses to neighbouring slots of one group
serialize on one lock. Flag updates on the head entry must still not
clobber the lock bit.

The same pattern also appears in the single-page write path (no recheck
once the lock is held), zram_bio_discard() (head recomputed after dropping
the lock) and zram_slot_free_notify() (head computed before trylock). These
come from the same cause and would be covered by the scheme above.

> Should ZRAM_STAT_HUGE_PAGES and ZRAM_STAT_HUGE_PAGES_SINCE be incremented
> (and decremented in __slot_free()) by nr_pages rather than 1 to match
> ZRAM_STAT_PAGES_STORED and the page-unit documentation in zram.rst?
> Similarly, zram_bio_discard() adds 1 instead of page_size >> PAGE_SHIFT to
> ZRAM_STAT_NOTIFY_FREE when freeing a multi-page slot, and
> zram_bio_read_multi_pages() and zram_bio_write_multi_pages() increment only
> multi_pages_failed_reads/writes without updating failed_reads/writes, so
> io_stat reports zero errors on multi-page I/O failures.

Agreed on all three. Nanzhe, I suggest:
 1. count HUGE_PAGES and HUGE_PAGES_SINCE in nr_pages, and subtract nr_pages
    in __slot_free();
 2. add page_size >> PAGE_SHIFT to NOTIFY_FREE in zram_bio_discard();
 3. also increment failed_reads/failed_writes on multi-page I/O failures.

> Does calling __slot_free() before zs_store() destroy unrelated live sibling
> pages if a partial multi-page write hits -ENOMEM?
[ ... ]
> If zs_store() fails under memory pressure, table[index].element is zeroed
> while ZRAM_COMP_MULTI_PAGES stays set on the untouched sibling slots, so
> future reads of those sibling pages silently return all zeroes.

Agreed. For a single-page write the overwritten data is lost anyway, but in
a partial multi-page write the sibling pages were not being written. Nanzhe,
I suggest storing the new object into a temporary handle first, and only on
success freeing the old object and moving the new one into the table entry
with zs_rebind_handle(). On failure the old object stays untouched.

> Does zram_write_page() leak leftover single-page tail objects and leave
> stale ZRAM_COMP_MULTI_PAGES flags behind?
[ ... ]
> a multi-page write over a window with leftover single-page tail objects
> (for example after a missed zram_slot_free_notify() trylock) never frees
> the tail handles, leaking zsmalloc memory and inflating statistics.

Partly agreed. The tail objects are not leaked forever: slot_free() frees
them when the whole group is released. They do stay allocated and counted
until then. Nanzhe, if that is not intended, the multi-page write could free
the tail leftovers right after a successful store.

> Conversely, when a single-page write overwrites a multi-page head slot or
> when __zram_write_page() fails in zs_store(), ZRAM_COMP_MULTI_PAGES is not
> cleared, [ ... ]

This is covered by the "store first, free the old object afterwards"
suggestion above: on a failed zs_store() the old object and its flags stay
consistent.

> Is it necessary for zram_write_page() to hold slot_lock() across
> page_same_filled(), zcomp_cstrm_get(), and zcomp_compress()?
[ ... ]

Agreed. Before this patch the compression ran outside the slot lock. Nanzhe,
for single-page and whole-group writes I suggest doing the same-filled check
and compression before taking the lock, and holding it only around
__slot_free() and zs_store(). zram_bvec_write_multi_pages_partial() can keep
holding the lock, since it is a read-modify-write of the whole group, but
please add a comment saying so.

> Can zram_bio_discard() free slots without holding their lock or destroy
> live slots preceding the discard range?
[ ... ]
> In the main while loop, head is computed locklessly and never revalidated
> after slot_lock(zram, head):
[ ... ]
> If the window instead upgrades from single-page to multi-page before
> slot_lock(2), slot_free(2) frees table[0].handle without holding
> slot_lock(0) and destroys live slots 0..1 before the discard start.

Agreed. head is derived from flags before the lock is taken, and only the
multi-page to single-page change is rechecked afterwards. This is the same
problem as the lock selection discussed above. With the lock chosen only by
position (index & ~(ZCOMP_MULTI_PAGES_NR - 1)), page_size can be read under
that lock and used for both slot_free() and advancing index, so no recheck
is needed.

> Does skipping partial multi-page slots here silently corrupt data on
> REQ_OP_WRITE_ZEROES?
> zram_submit_bio() routes both REQ_OP_DISCARD and REQ_OP_WRITE_ZEROES to
> zram_bio_discard().  Skipping a leading partial multi-page slot here (or a
> trailing one when n < page_size in the loop below) completes
> REQ_OP_WRITE_ZEROES with BLK_STS_OK while leaving stale non-zero data
> intact.

For REQ_OP_DISCARD this is the existing behaviour: skipping a partial unit
only wastes some memory, and the unit just changes from PAGE_SIZE to the
multi-page size.

For REQ_OP_WRITE_ZEROES it is a new problem. Before this patch a
page-aligned write-zeroes was always executed, because the skip only
happened for sub-page offsets, where zram does not advertise write-zeroes.
Now, for example, zeroing one page inside a live multi-page slot is skipped
and still returns success, so that page reads back the old data instead of
zeros.

Nanzhe, I suggest not supporting write-zeroes when CONFIG_ZRAM_MULTI_PAGES
is enabled (do not set max_write_zeroes_sectors). The block layer then
writes zeroes with regular writes.

> Because zram_bio_discard() now leaves partially covered multi-page slots
> unzeroed, shouldn't zram_add() stop advertising .max_write_zeroes_sectors
> when CONFIG_ZRAM_MULTI_PAGES is enabled (or handle partial zeroing for
> REQ_OP_WRITE_ZEROES)?

Agreed, same as suggested above.

> Can this loop in zram_bio_discard() destroy live data before index or stall
> index advancement when index is not aligned to ZCOMP_MULTI_PAGES_NR?
[ ... ]

Without concurrency this should not happen: the prologue moves index to a
window boundary, and a window is either all multi-page or all single-page.
It can only happen if the window changes between computing head and taking
the lock, which is the discard race discussed above, and the same
position-based lock fixes it.

> Won't WARN_ON_ONCE(bio->bi_vcnt != 1) fire on every swap write bio, and can
> classifying the entire bio here corrupt data on fallback?
> swap_bdev_submit_write() initializes swap write bios with bio_init() and
> sets bio->bi_iter.bi_size directly without incrementing bio->bi_vcnt, so
> bio->bi_vcnt is 0 on every swapout bio.
[ ... ]
> In zram_bio_write(), if zram_bio_write_multi_pages() commits an earlier
> multi-page window and a later partial chunk returns -EAGAIN, replaying the
> entire bio through zram_bio_write_page() overwrites slot 0 with a single
> page without clearing ZRAM_COMP_MULTI_PAGES on slots 0..3, [ ... ]

Agreed, the WARN_ON_ONCE would fire on every swap bio. The WARN was added
because swap might merge several folios into one bio, but for synchronous
devices such as zram it does not: swap_add_folio() submits right after each
folio (WRITE with SWP_SYNCHRONOUS_IO, and swap_read_folio() for reads), so
the bio has one bvec.

Nanzhe, I suggest:
 1. drop the WARN. Classify the bio only by bi_iter.bi_size and the start
    sector, and add a comment saying that this is only a hint for the first
    window, that swap submits one folio per bio for synchronous devices, and
    that other bios are handled window by window in the write loop;
 2. on -EAGAIN, fall back only for the part not handled yet (pass the iter
    back from zram_bio_write_multi_pages()) instead of replaying the whole bio.
    Replaying goes through __slot_free(), which does not clear
    ZRAM_COMP_MULTI_PAGES, so a window already written as multi-page keeps
    its flags.

> Does this self-deadlock on zstrm->excl_lock when decompressing a
> two-segment compressed object with a stateless compressor under memory
> pressure?
[ ... ]
> The current task recursively locks zstrm->excl_lock while holding
> slot_lock(zram, index), zspage_read_lock(), and down_read(&zstrm->lock),
> hanging swap-in, compaction, and CPU hotplug.  Forcing exclusive mode on
> stateless backends also degrades concurrent partial swap-in scalability.

Agreed. For a stateless backend, zcomp_decompress() assumes the caller took
the stream in shared mode, and falls back to mutex_lock(&zstrm->excl_lock)
when kmalloc() fails. zram_read_partial_from_zspool() always takes the
stream exclusively, so it already holds that lock.

Nanzhe, I suggest choosing the mode in zram_read_partial_from_zspool() the
same way read_compressed_page() does, so zcomp does not need to change:
 - zcomp_shared_decomp() true: use ZCOMP_DSTRM_SHARED and decompress into a
   temporary buffer instead of zstrm->decomp_buf;
 - otherwise: keep ZCOMP_DSTRM_EXCLUSIVE and zstrm->decomp_buf.

> Can racing with a slot free and single-page reuse between
> test_multi_pages_comp() and slot_lock() crash the kernel or leak stale data
> from zstrm->decomp_buf?
> Neither zram_bvec_read_multi_pages_partial() nor zram_read_page_size()
> rechecks __test_multi_pages_comp(zram, index) under slot_lock().
[ ... ]
> Additionally, zram_bio_read_multi_pages() calls
> flush_dcache_page(bv.bv_page), which only flushes the first page or folio
> when a block-I/O bvec merges multiple order-0 pages.

Agreed on both. The read side does not recheck under the slot lock. For
swap-in this should not be hit, since the page being read is still in use
and keeps the multi-page object alive, but a plain block device read racing
with a discard or an overwrite can see a slot that is no longer multi-page.

Nanzhe, I suggest rechecking under the slot lock and returning -EAGAIN, as
the write side does, so the read falls back to the single-page path for the
part not handled yet.

For flush_dcache_page(), please flush every page of the bvec (or use
flush_dcache_folio() for a folio), since a multi-page bvec covers more than
bv_page.

> +   slot_lock(zram, index);
> +   mark_slot_accessed(zram, index);
> +   slot_unlock(zram, index);
Is this second slot_lock()/mark_slot_accessed()/slot_unlock() pair
redundant?
[ ... ]

Agreed, it is mostly redundant. Nanzhe, I suggest:
 1. read: zram_read_page_size() already marks the slot, but
    zram_bvec_read_multi_pages_partial() does not. Mark it there under its
    lock and drop the pair in zram_bio_read_multi_pages();
 2. write: the store paths already mark the slot, so drop the pair in
    zram_bio_write_multi_pages();
 3. discard: take the slot lock before the loop only when the request does not
    start on a slot boundary, so the common case does not pay for it.

> Can dispatching the entire read bio based solely on the first slot crash
> the kernel or disclose stale buffer contents on mixed-granularity bios?
> can_swapin_thp() checks only swap-entry contiguity, so a single large-folio
> swap-in bio (or a filesystem read on zram) can span both multi-page and
> single-page windows without any race.
[ ... ]

Agreed. The swap PTEs only carry consecutive offsets, not the order the pages
were swapped out with, so can_swapin_thp() cannot rule this out. The swap
allocator keeps different orders in different clusters, so it should be
rare for swap-in, but order-0 allocations can steal free slots from
higher-order clusters, and non-swap users of zram have no such guarantee.

Nanzhe, I suggest dispatching per window instead of per bio, for both read
and write: for each ZCOMP_MULTI_PAGES_SIZE window, take the window's
position-based lock, check under that lock whether it is multi-page, and
then handle it as multi-page or as single pages. With
CONFIG_ZRAM_MULTI_PAGES disabled the window is one page, so the same loop
covers the single-page case.

Since the decision is made under the lock, this also removes the need for
the hint/recheck/-EAGAIN fallback and for the bi_vcnt WARN discussed above.

> Can zram_slot_free_notify() free a slot without holding its lock if the
> window transitions between multi-page and single-page before
> slot_trylock(zram, head)?
> head is computed locklessly and never revalidated after acquiring
> slot_trylock(zram, head):
[ ... ]
> Also, because test_slot_flag(zram, index,
> ZRAM_COMP_MULTI_PAGES) is not checked below, a notify for an already-clear
> slot when one sibling remains frees that live sibling's object.
[ ... ]
> Revalidating zram_slot_head_index(zram, index) == head under the
> lock would avoid acting on a stale lock target.

Agreed on both.

The stale head is the same problem as in zram_bio_discard(), and the
position-based lock above fixes it.

The missing flag check is a real bug: swap sends a notify for every freed
slot, even one never written to zram, so a notify for an already-clear slot
can free the object a live sibling still uses. Nanzhe, I suggest freeing the
whole object only when index itself still has ZRAM_COMP_MULTI_PAGES and is
the last one; otherwise leave the object alone.

> Can zram_slot_free_notify() wipe out the last live sibling page when called
> for a slot whose ZRAM_COMP_MULTI_PAGES flag is already clear?
[ ... ]

Agreed, this is the missing flag check discussed above; the same fix
applies.

> Should the per-I/O multi-page read/write counters live in zram->pcpu_stats
> as local64_t instead of global atomic64_t fields in struct zram_stats?
[ ... ]

Agreed for the four count counters, which are updated on every multi-page
I/O. Nanzhe, I suggest moving them into enum zram_pcpu_stat and using
zram_stat_add()/zram_stat_read(). The failed and miss_free counters are only
updated on errors, like the existing failed_reads and miss_free, so they can
stay as atomic64_t.

