Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C42C7606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dkbtCfGD
Received: by kanga.kvack.org (Postfix)
	id 6C6F26B05BA; Tue,  8 Dec 2026 21:08:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 651636B05BB; Tue,  8 Dec 2026 21:08:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 519846B05BC; Tue,  8 Dec 2026 21:08:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C104E6B05BA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:08:29 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 35CD31402BF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:08:29 +0000 (UTC)
X-FDA: 85522810338.10.C7C5622
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 1365AC000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:08:26 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dkbtCfGD;
	spf=pass (imf28.hostedemail.com: domain of devnull+daejun7.park.samsung.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+daejun7.park.samsung.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796782107;
	b=KSBWldmRD0CzmKjNmsC+yiJ8EGdFDuiudCdHCGqE2RP2DuU3Tg6LB1YyhQWEOp6Y1iIuhl
	L5U1R2jaX8WaqHqMSY7YNYyMojXMnedf88uKNyiRX9g20+Oswg1eVbjEyjOJOMWNE+mp0L
	3KEHZrVviino5xeO4liS8XcDTAeJy6k=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796782107;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=4P0gYzee1S6c9NVAuFS7NwESOsouMI3MUOe/CZMiHe4=;
	b=gD7SA2Pc2hM0Z2NVBbIyhm7PZnEHlYx3MFEiLrJnO1Tr7L9nfNtynhcLbLWlM7mojvUhwr
	pcbtN05U3lqBfmgix/9J0PNApdcISxYGXGNbfxKn8nEvBWRdC7n+j16huw5zqo2etV2QwO
	K5fscbCuKNzSiTaY59UnFvU6OXLoU3Q=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dkbtCfGD;
	spf=pass (imf28.hostedemail.com: domain of devnull+daejun7.park.samsung.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+daejun7.park.samsung.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 34EFC42A8D;
	Wed,  9 Dec 2026 02:08:26 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796782106;
	b=oYUoKw+ULFzfOQ2s54fFlbd2AZPIVdtJL4o2xc6ZabYkEF0BD9nKrVeyywV/sGV5eFgP
	 OuQr+RKKFE587mVyVHZa+5EqRZjEwSwCGOoB4odxTGeUox2H01r/E+H4n3S3ul6YT4Th0
	 tvzgUVebSmOx68Mrl7cGBPN7VOKCiVbw7hq1mbqzJAKqlPigkLycojkKKSDZ0qVe/tdpd
	 b7drhEIzQkN/rHN6CV6pdUJPOsUPABxZz1aLXH6PXtCf8snctp68aNHHRDaUDDLHlHQQJ
	 Yt7mreysbvncbmFWQNy5QpNvptUNoDoZI7m/W0PFVFmQIa/CRyWxfr6a+Me7XmQFNYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796782106;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=4P0gYzee1S6c9NVAuFS7NwESOsouMI3MUOe/CZMiHe4=;
	b=1eA70dSkdruavFNXxuLSsbE4VoII8+IGIai7Q5gr0ybpqqIGj9P7I3LIpufS0FgLw7+c
	 KVfz7cmARd1hcGGewkcJb/9viJx4HFHHBpKKWfUJWoZre69hzm8r1hMqItkl85XkypQ3X
	 iV8yN1gbKvBF9JjEgEmAKUt03fR1s8BRjEE47A1BA7PdTtUjUh6QzciwvCE+NC6lMmIna
	 H+RMOJbzQkkaz6EFJqz5AGj1iLP19oP9eYE1jgSoE20iRVEW6WRUnrexj09Bh9shGcn50
	 W9PZOpYZxIdbk8314YNPmkBbOBUXIWZLGsaPRlIRN716VzuUfsrSQgi89rOqoq5bWRA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3CFDB1F00936;
	Wed,  9 Dec 2026 02:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796782106;
	bh=4P0gYzee1S6c9NVAuFS7NwESOsouMI3MUOe/CZMiHe4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dkbtCfGDXHrSx9+QdQmhMksVslpikar1/QQSDJq+g8SJwDZO0mDGadmS29kRfI9v9
	 GOlYjXIv2dBui0GpOsqXGlWQ9ls5H+mJPSH3MIWVpwGf7OlZG3gnr9SEc/J2RiMDSw
	 Hm3Vop6OlPAMMP4arGLRY+oCSqQ6HeHN4/h/VkO4b5+NqhFHrCe1TwDEQ1rAnxufsd
	 woOpr4ulHWBA9mYGFwXond03hO2LAEImFxzIRWXqwQ8Ip5zxWqMCiJ+lfeZzwvxfEa
	 /cRKvnR6K6LJNcH+zHBICkaIp6DMKTMfaT/rBzIJcWpsxfVF0dNgtHux97Y1YPmgec
	 9lZG5beSqemDQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 88EB8516B2;
	Wed,  9 Dec 2026 02:08:24 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Wed, 09 Dec 2026 11:08:23 +0900
Subject: [PATCH v3] mm: fix /proc/kpagecgroup oops during large folio
 allocation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-kpagecgroup-alloc-v3-1-980183a117c8@samsung.com>
X-B4-Tracking: v=1; b=H4sIABa4GGsC/4XNwQ7CIAyA4VdZOIsBzBh68j2MB+g6RtwGAUc0y
 95dtpsXTXr5m/TrQhJGh4lcqoVEzC45P5U4HSoCvZ4sUteWJoIJyQVT9BG0RbDRz4HqYfBAsW6
 NNDWITgEpdyFi5167ebuX7l16+vjeX2S+bX9pmVNOFfKmjFRNC9ekxzRP9gh+JJuXxV9DFINJf
 TaadQ1j5ttY1/UDgg8OmPgAAAA=
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Matthew Wilcox <willy@infradead.org>, Zi Yan <ziy@nvidia.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Harry Yoo <harry@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, cgroups@vger.kernel.org, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796782102; l=8128;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=rBUVCfbF/EFxgeZdR0MPjGxT3j1k6jlg0XzgptC+rro=;
 b=3qLiq3eZ27KhKw6I9AFjhxzM1oDuWSRTux3PS64ovXQtofLRZgFUZTeuvK2lbO8HB184kRBe7
 BUzEgQvJVTzA5Fq7TuysKas/B3/61Fu1+CKblx+JmK6R+WXz8hNLCqJ
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: wcwn6ayzc1x5qwaaid6qc3rgefqe4sdg
X-Rspam-User:
X-Rspamd-Queue-Id: 1365AC000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796782106-939629
X-HE-Meta: U2FsdGVkX18J0NPRlW2yErV27dnZ2R6FhVafs9Hqzl6LsotmWJ6lrzvYtMrGIqseTrg0j2zZAdx+0xB0i4nCzvJwc58XDly413/YYIeAXG9SBUO682/zgif5xrFz7kC7h3pckxPj6xSJwgS5gYwijSD4NpSSWeEWGXyW2TEQlWbceQxcd7IXU+bYE5ujJH3cIIy78OR3pEAcn0hYCpLEZfNo526II+8R1XRsNrh/RDFThrDXIfzU39L6aCHuVCATs7b0YRpazG8gE29gddliuSp92ekzO1H4iDTVcctCE/XmmTX/Oc65HSavjcpbyohJvmU2UrqRCbNnunTk/CQsTWKixsKRkWAl354reExOZHkAmVm9nj+ms0DF3XbNI0cKIiOc9PPIPpAjI95TjbaHuKtO2U4BC1ejpkgBMz/HMp0lSeC4IIEYaZRe3wL3EyWsKvFJZgl+NTTxWneBEw+LurtKqjo8rxOG/5Hi4b1sE7cZaO9xVLzmdc2KJdrsYHokjALPg2COCXXzVEWoz8ncGCBoYwwPeSMeNbazNDRGKHExGZ+MjDKQR3q1gzBFjNStxFNgh9d4418rbHlUhm1V8N4kfn6xmb64nKaEju+p2aA6AnuTpDxL9iqa2CGYGYtZNZasPwHcAdLXRInF42PoBcp7x3wzlOF2N2kIwhrZXPXHY0/lUqRzgCpH5bABYONdARspzcyFzaLidEWvN5XU7ye16jx0z99mllbuT6vG+wvxJ29aSeZijCTr8lg4w9yPff1Rz4Ptfbar8mYBgGT+9Zhik9f6xWEY7TwVi4EXeVx24GTdaJCTjO7uur24teFrCv9FyehNMLf0HbBZRDuOcjgp+GhBngr/JlmDnSABIhXEKoYXdzzL1E3Vb1CFdRdyQqIg+JaEsA72YdMIxSBrRbim9zA7VKuIIeKi0KmxskcoDf4Y4qb+XizJEYAk+qlOCexD+/l4ON/e99Lg5IP
 ZIzZPDVp
 FU/uyMLMFVniiCS85J05l3H2vgnppiRt8hq2/jiFkMdNbZe/7QTmnvDA3mQdD029rDjWWgXg8QRdmtppd4jZBxSsGdCKUYk2oloOBU6y66LuKqEcrprdWChF0sGtwVXYzuAZCg6CWbETcZ9dxAxXJ6N1gr03moUvB7CKrSDVHQkRII3klLes5XaydSwbP05hhy4FYKQ+gZNTevTlVTEFmeyUWMYOuuzEKtq2toIcDiLA+IcfDD3wwD/kZrWr2gxzcKsLsYdFhRaEPl244I1w2Mo/fROo9Eidscw8SSe5YvZL68NsAr7RjIE7/shbFIzFDI/Gj3qt4THUkh1b7awyWxuqcVLuifbTy8R7uLQHyQQGrE4IxmY4hz0O+2B++P5Yi8MAaBUNjmVR+pDEWxTbIZI0o3P6s4J3ZqjZAW9hNvJe417v2V1up16DKtGbl0l323p/Y0J4eJHnl95lky1UWIpUDcZ/B5NcB4GUN+4F3CnT0OFfV+yRcOUmpei3mhHH9txshoXldCdyjEnzfo8g67o9G6lwWlVOcAIntRJBH+ZmSm1yi0eZUz2R7UaaSPXhQUmDPPlAl/Pids0PgZ6TPgWs0h/BD/TkWVj+xzQWh4GrjZyefu/qUXLE/HQJOXCem3JVdNWNvX2fqjiphKvTLEaJKR3CGiPAIto8mJN+mzCXnEWFW9ryk+YmhwXBS00o5XIOE0scYyRCKkScU9rIErq5hst2P0U4TJfqFeEelwzyuIA6NJ0vs2QjTTOYNl3fxDblO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daejun Park <daejun7.park@samsung.com>

Reading /proc/kpagecgroup can oops when a large folio is allocated at
the same time. Reading the page_owner debugfs file can oops in the
same way. Both need root.

page_cgroup_ino() can see a free page as a folio and then load its
memcg_data after prep_compound_page() made it a first tail page. There
memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
objcg pointer.

A PageTail() recheck after the load misses a page that becomes a tail
and stops being one in between. Instead, decode the loaded value in both
readers with memcg_data_lockless_objcg(). It returns NULL for every
value _nr_pages can take. On 64-bit big endian it also returns NULL for
an objcg at a power of two up to MAX_FOLIO_NR_PAGES << 32. Non-kmem
folios charged to that objcg then read as uncharged.

Fixes: 4996fc547f5b ("mm: let _folio_nr_pages overlay memcg_data in first tail page")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/f53ea242-be39-4031-b860-f7c4f7b1c11c@kernel.org/
Suggested-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Tested on x86_64 with KASAN (mm-new): six threads read
/proc/kpagecgroup at head + 1 of THPs that are faulted in and
unmapped. Base oopsed in 4 of 4 runs of 300 s, this patch in none
of 4. With a test-only udelay(200) before the load, base oopsed
after 0.28 s and this patch ran 300 s, rejecting _nr_pages (0x200)
163,294 times. Compile-tested on s390 and i386, not run on big
endian.
page_owner and hwpoison injection with a memcg filter were checked
by code reading only.

The decode is from Zi's reply. He wrote it with an LLM and tested
it on arm64.

"mm/huge_memory: set memcg_data before a split page leaves the
folio" and "mm/page_owner: also check PageTail before reading
memcg_data" are still needed so that a split reports the memcg.
This patch updates a comment the first one added.

Before v7.1, memcg_data of an LRU folio holds a mem_cgroup pointer,
so a backport to 6.15 through 7.0 needs a different decode.

Changes in v3:
- Decode memcg_data in the two readers instead of setting bit 0 of
  _nr_pages, as Zi suggested.

Changes in v2:
- Subject and opening paragraph as Andrew suggested; drop Cc: stable.
---
 include/linux/memcontrol.h | 42 ++++++++++++++++++++++++++++++++++++++++++
 include/linux/mm_types.h   | 10 ++++++++++
 mm/huge_memory.c           |  3 ++-
 mm/memcontrol.c            |  4 +++-
 mm/page_owner.c            |  2 +-
 5 files changed, 58 insertions(+), 3 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 72a2a385b35..670be1515ce 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -15,6 +15,7 @@
 #include <linux/hardirq.h>
 #include <linux/jump_label.h>
 #include <linux/kernel.h>
+#include <linux/log2.h>
 #include <linux/page_counter.h>
 #include <linux/vmpressure.h>
 #include <linux/eventfd.h>
@@ -24,6 +25,7 @@
 #include <linux/page-flags.h>
 #include <linux/shrinker.h>
 #include <linux/irq_work_types.h>
+#include <asm/byteorder.h>
 
 struct mem_cgroup;
 struct obj_cgroup;
@@ -506,6 +508,46 @@ static inline struct mem_cgroup *folio_memcg_check(const struct folio *folio)
 	return obj_cgroup_memcg(objcg);
 }
 
+/* Where folio->_nr_pages sits in the memcg_data word that it overlays */
+#if defined(CONFIG_64BIT) && defined(__BIG_ENDIAN)
+#define MEMCG_DATA_NR_PAGES_SHIFT	32
+#else
+#define MEMCG_DATA_NR_PAGES_SHIFT	0
+#endif
+
+/**
+ * memcg_data_lockless_objcg - decode memcg_data read without a reference
+ * @memcg_data: page->memcg_data, read with READ_ONCE()
+ *
+ * A PFN walker that holds no reference can take the first tail page of a
+ * large folio for a folio. There memcg_data overlays folio->_nr_pages, a
+ * power of two no larger than MAX_FOLIO_NR_PAGES, and the rest of the
+ * word is zero. A recheck after the load does not help: the page can
+ * become a tail page and stop being one again in between.
+ *
+ * So decide from the value: return NULL for such a page count. A real
+ * memcg_data is 0, has MEMCG_DATA_OBJEXTS set, or holds an objcg address,
+ * which lies above that range on 32-bit and 64-bit little endian. On
+ * 64-bit big endian the count sits in the upper half, and an objcg at a
+ * power of two up to MAX_FOLIO_NR_PAGES << 32 reads as uncharged.
+ *
+ * The caller must hold the RCU read lock while it uses the result.
+ *
+ * Return: the objcg that @memcg_data points to, or NULL.
+ */
+static inline struct obj_cgroup *
+memcg_data_lockless_objcg(unsigned long memcg_data)
+{
+	if (memcg_data & MEMCG_DATA_OBJEXTS)
+		return NULL;
+
+	if (is_power_of_2(memcg_data) &&
+	    memcg_data <= MAX_FOLIO_NR_PAGES << MEMCG_DATA_NR_PAGES_SHIFT)
+		return NULL;
+
+	return (struct obj_cgroup *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
+}
+
 static inline struct mem_cgroup *get_mem_cgroup_from_objcg(const struct obj_cgroup *objcg)
 {
 	struct mem_cgroup *memcg;
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 4c576e24ce4..f4b9abb514e 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -462,6 +462,13 @@ struct folio {
 			atomic_t _refcount_1;
 	/* public: */
 #ifdef NR_PAGES_IN_LARGE_FOLIO
+			/*
+			 * Overlays memcg_data, which PFN walkers that hold
+			 * no reference may read. memcg_data_lockless_objcg()
+			 * relies on this being 0 or a power of two no larger
+			 * than MAX_FOLIO_NR_PAGES, and on the rest of that
+			 * word staying zero.
+			 */
 			unsigned int _nr_pages;
 #endif /* NR_PAGES_IN_LARGE_FOLIO */
 	/* private: the union with struct page is transitional */
@@ -524,6 +531,9 @@ FOLIO_MATCH(flags, _flags_1);
 FOLIO_MATCH(compound_info, _head_1);
 FOLIO_MATCH(_mapcount, _mapcount_1);
 FOLIO_MATCH(_refcount, _refcount_1);
+#ifdef CONFIG_MEMCG
+FOLIO_MATCH(memcg_data, _nr_pages);
+#endif
 #undef FOLIO_MATCH
 #define FOLIO_MATCH(pg, fl)						\
 	static_assert(offsetof(struct folio, fl) ==			\
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 15acb509d3e..15737db4931 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3860,7 +3860,8 @@ static void __split_folio_to_order(struct folio *folio, int old_order,
 		 * clear_compound_head() makes new_folio visible as a folio to
 		 * lockless, reference-free PFN walkers. In the first tail page,
 		 * memcg_data overlays folio->_nr_pages. Set it before clearing
-		 * compound_head so readers cannot mistake _nr_pages for an objcg.
+		 * compound_head so readers see the folio's memcg rather
+		 * than no memcg.
 		 */
 		new_folio->memcg_data = folio->memcg_data;
 #endif
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 3d040fea074..6a7dd9e11fd 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -375,6 +375,7 @@ struct cgroup_subsys_state *get_mem_cgroup_css_from_folio(const struct folio *fo
 ino_t page_cgroup_ino(const struct page *page)
 {
 	const struct folio *folio;
+	struct obj_cgroup *objcg;
 	struct mem_cgroup *memcg;
 	unsigned long ino = 0;
 
@@ -386,7 +387,8 @@ ino_t page_cgroup_ino(const struct page *page)
 	 * page_folio(). Pairs with smp_wmb() in __split_folio_to_order().
 	 */
 	smp_rmb();
-	memcg = folio_memcg_check(folio);
+	objcg = memcg_data_lockless_objcg(READ_ONCE(folio->memcg_data));
+	memcg = obj_cgroup_memcg(objcg);
 
 	while (memcg && !css_is_online(&memcg->css))
 		memcg = parent_mem_cgroup(memcg);
diff --git a/mm/page_owner.c b/mm/page_owner.c
index 4c040a06f31..f602691be37 100644
--- a/mm/page_owner.c
+++ b/mm/page_owner.c
@@ -581,7 +581,7 @@ static inline int print_page_owner_memcg(char *kbuf, size_t count, int ret,
 		goto out_unlock;
 	}
 
-	objcg = (void *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
+	objcg = memcg_data_lockless_objcg(memcg_data);
 	memcg = obj_cgroup_memcg(objcg);
 	if (!memcg)
 		goto out_unlock;

---
base-commit: 322dd7b72d346339df1dbcb3fd48a9842b8fa2a0
change-id: 20261208-kpagecgroup-alloc-e5db6b5c2f8c

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>



