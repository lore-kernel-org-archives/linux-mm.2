Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA99C606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 08:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=PSemRurO
Received: by kanga.kvack.org (Postfix)
	id 7F3056B05B1; Mon,  7 Dec 2026 03:01:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A3C66B05B2; Mon,  7 Dec 2026 03:01:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6923E6B05B3; Mon,  7 Dec 2026 03:01:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 43EE66B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:01:51 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 534FB808FE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:01:50 +0000 (UTC)
X-FDA: 85516443180.28.EDE88A1
Received: from mta-64-228.siemens.flowmailer.net (mta-64-228.siemens.flowmailer.net [185.136.64.228])
	by imf01.hostedemail.com (Postfix) with ESMTP id 6EC0F40011
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:01:48 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=siemens.com header.s=fm1 header.b=PSemRurO;
	spf=pass (imf01.hostedemail.com: domain of fm-456497-20261207080144e7123e791a000207ee-4ikHvg@rts-flowmailer.siemens.com designates 185.136.64.228 as permitted sender) smtp.mailfrom=fm-456497-20261207080144e7123e791a000207ee-4ikHvg@rts-flowmailer.siemens.com;
	dmarc=pass (policy=reject) header.from=siemens.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796630508;
	b=Q2xZUmWfeLwf6XBNNMoOLXxZN5KOk3BH2jJWrcoJXqZ8TMSlGo71+h9QcGBYuVE2eDvvVh
	41Z4pqGCWPVcIQkXgYofOhZwETjCpgrb+Q0hc4fU0CXcQVwUusmchCzKtxohYsGnVnk2Wv
	qaXGhMBdurJOP4HlXs3Hu0elENtrM3s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796630508;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=U7Il51s7+H7qwKgtLcwIWhHyv4OQgS+3XP2biYcm7dE=;
	b=CSMBZNRyIO/qzruo8wTvl4dEtNmiQaPxVGvo+hr3X36aJxqWZTzuN818xPL7eoQTsedbI4
	9PdHCPJ9FIVbP62TfQ7rDJiKeRgp299MsSq5RjG28T3KrBmyEgpP0TXTlloYSuENyC0yW8
	J971gfai0/p9misJOvkiJJHkm9CJwpE=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=siemens.com header.s=fm1 header.b=PSemRurO;
	spf=pass (imf01.hostedemail.com: domain of fm-456497-20261207080144e7123e791a000207ee-4ikHvg@rts-flowmailer.siemens.com designates 185.136.64.228 as permitted sender) smtp.mailfrom=fm-456497-20261207080144e7123e791a000207ee-4ikHvg@rts-flowmailer.siemens.com;
	dmarc=pass (policy=reject) header.from=siemens.com
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 20261207080144e7123e791a000207ee
        for <linux-mm@kvack.org>;
        Mon, 07 Dec 2026 09:01:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=U7Il51s7+H7qwKgtLcwIWhHyv4OQgS+3XP2biYcm7dE=;
 b=PSemRurOy5XYfzzDT8OAKFxsyzB2+p7aGt3mjtp1cEFqTFIeajSy6jX1Nzqkz3zrOcYH7f
 lF+B/3uND7WRyQS6HBipUEXT41QgfpLX5mL4vi+KBPx9+H6XK6iE41pnGYtVbDJfSEht0Ft0
 Y2Ik0T4ncHH60QqJpfJC8wlmJzRcuerq7OEsQ/VQM7SqqlQxkWBAod51CZ5UhUezfKSDooUv
 FYQ0eJhV6xhz5STuqfWZh/GwDO1jjJ2p0tPOE/UVBd0wfvIRn0IQ0SF0vu1Ev9XLNwz3SJ8S
 53x/1CxB+NxD1i4I5WQTXySwj0KMdj22Jvcv2Ih8GpOZgbSwdXmZrs+Q==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: linux-mm@kvack.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH v3] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init stubs to inline
Date: Mon,  7 Dec 2026 09:01:34 +0100
Message-ID: <20261207080140.29643-1-alexander.sverdlin@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer
X-Stat-Signature: jbwipso8e1xkesac6ab4kbwmf7djfyqo
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6EC0F40011
X-Rspamd-Server: rspam01
X-HE-Tag: 1796630508-546017
X-HE-Meta: U2FsdGVkX1/K+SdkoeJrsSjqFmH6XBz/H+xzOSsHagH08r4oUWJ9UmHnAkN1LQPxdd0aE/z2swdpNAwR8UYq95x87KUMn0MKdttwnTps1tw1SkNF19KsF7HPDudp9sBMu/d+X1H+VE73O6I6DD5rARASjtf418X9PbHFSFh60aKm4LvYe3fARsT+kyPbl7zIEibP0YaN3lHebCPSLv1bP+lh08jr6O+fkJ9uV99BKN1lDw/YwMl7hq+4blnAb1k+udh4RACmkkdLEghKEpJ48glXlyNI1uiTxc2QIsTAuCmpkfYrUb/kPjTlT+XUeZgLGa5wHr6s+Amv5tfDg18SCR9fyz8INXGPp8rNtZlSHaoEENDJT16+aDSm7Nor9NX5iI32M4PnBMAfBuTbo9/YRwn/G0CrnKBZif2qal2E60fWvBZtNzjwjjyQ6L3NdD2pNjVN+gUAdOu9YXovDs4YtflVCt5iRoAXRr/KGoK7Dw7oYCHMJUmH4kQwFrOEU4BSsI/EjRkM9ChK+pRf86bhL1A7P0OuhLAqktIOu+YlsxINfNa9ZLP3yjhEZ1RUo9+VzPi9htoZ7I5dA0hKANeJ2MLyTrO9qSjtqzolP+t83TLNCvCnXPt9t972GELEWnsYRE0ruTfFzSH76kO4ejXiqORYMxmujgcRboPma53AGuVhL2rZ8dXy/o/ZSxEw5blqrXWJrN5xKgRl1Veh6zw+CVMh4KImY1UctKkOmaUk9rDv+2ZgHo1Ra2la8vw1+4ynkIcEYzh7RpVBbcltR/MpHMwtepR3Jwo7Zp/4Mt3RuluydrbWyduPttG66LtlV3XAKbT7ufx9veb3sD0dFMHMVkSXLTQE8OQer+hwlzNVP3tlG3+N0RXgS6ucMswu29Fh2dmECw/kqdSAHLlcvpRbmQ4Wh7DyOmUt8TOug0KO03z4FUR229SQiz/A2GBz6bU4ZANrybJC/+vuHD0LcS3
 wFZH+Kf+
 jZ5I3sRomR5HKr3pUhz6bpBKCsc24f3Yh0SlpJQJ3ejseMQnHETEDLnXoFI++Nsx3tQu6mm1WplfcY6GEN2FHNz9aGBLD531/JH/BnYejTHP5MATQeudj6SKiY9Yb88B2AwVkQBcyoIUdPN8mCAEUG6yFkbtSqc6uvjbKMcanxnTW78gGRRsVukgpJ/HOLzMgAEPL3qtnfF5lLmeDlTfJ+74b5wxUgpRBKe88WRf6hIg4RDdluidnPpZwxwIX2lQD1clbJ3/JfHheMf8kOV+j3/klytPbV3kvhSZdEPDAayp0k/Pr42AXpct7PEJpQ/4NsS16ksSlPO6yZYjmtOliy4p0BfsuRLpkv9xHmkdOU+ytD3XnwHQnmOLIGhl2HicpidOazQhzd4Ti9JdfufKMB+t+wDDa7NF8kJt55gBlLTeUnRtpk99HfMSQWoo55gOnv1DLCc/2GYJFNSubBzjqdrRhuBDqto/0bzNJ6vZZ2u03gEFl2D3M/q57t3FBu2CcXCLwrNFFlq0lHg7GZEmAjr2jnAGbKf6yZgvNsGX/WvA2fXA0ipn3Qcz+TjUKLq+8iaM0Fou3hZd7IdJYcuS/nkY/WSSUJaz1WEy9jaJpassOHgjlUwRq/In8inXNQXxGg0YeodjkZr5bVO44pCVa7046mih4mtkZj89Q3+g4uYAgqt16Opbag0yuP468UX1GpKXpzX2htIX4eGKA0sE5HWTIPCdWsB8WxCHcNPxwYi7G3Gmvu56pAGcR7OAgAOEwjEZnTDQQZ3WBFYvqwcJ0YxXWeCGE6WVR1/uo4Zxacq3s/WUE0FzY+d1lWocaQXYT+g2bcDjysRAyFS1W3zyTfAt7TkPIji8TRI0nVf3tVFQEMiwawfNQpcTmNd0yobICTy89A/p4fO+MFiGNCuBffeQDX/wySZuzuvTxv7svlR0QLKE5XUJX/6q7UtunypX0zJi8zEd6lEiaoPQHXHE4ITYhVA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

Without CONFIG_MMU_NOTIFIER, mmu_notifier_range_init() and
mmu_notifier_range_init_owner() are macros which discard all arguments
except range, start and end. A local variable which is only passed to
them is therefore reported as unused, but only in !CONFIG_MMU_NOTIFIER
builds.

This already caused build failures in stable kernels (e.g., 6.1.y [1]),
so prevent more problems like that by avoiding macros here. Turn them
into static inline functions with the same prototypes as in the
CONFIG_MMU_NOTIFIER=y case, so that all arguments are consumed and
type-checked. No change in generated code.

[1] https://lore.kernel.org/all/20261204131908.1140787-1-alexander.sverdlin@siemens.com/

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---

The 6.1.y build failure has been fixed separately by a stable-only patch
(4c0a67525cc8 in v6.1.194), so no backport of this cleanup is needed.

Changelog:
v3:
- replaced 6.1.y details in the commit message with a generic statement
  and a reference (David)
- dropped the backport note, 6.1.y has been fixed separately
v2:
- extended commit message, dropped Cc: stable
- re-formatted functions' headers
- https://lore.kernel.org/all/20261203154538.1660381-1-alexander.sverdlin@siemens.com/
v1:
- https://lore.kernel.org/all/20261202121602.3159289-1-alexander.sverdlin@siemens.com/

 include/linux/mmu_notifier.h | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/include/linux/mmu_notifier.h b/include/linux/mmu_notifier.h
index 5db78e5761c5c..191cfa95375ce 100644
--- a/include/linux/mmu_notifier.h
+++ b/include/linux/mmu_notifier.h
@@ -570,11 +570,20 @@ static inline void _mmu_notifier_range_init(struct mmu_notifier_range *range,
 	range->end = end;
 }
 
-#define mmu_notifier_range_init(range,event,flags,mm,start,end)  \
-	_mmu_notifier_range_init(range, start, end)
-#define mmu_notifier_range_init_owner(range, event, flags, mm, start, \
-					end, owner) \
-	_mmu_notifier_range_init(range, start, end)
+static inline void mmu_notifier_range_init(struct mmu_notifier_range *range,
+		enum mmu_notifier_event event, unsigned int flags,
+		struct mm_struct *mm, unsigned long start, unsigned long end)
+{
+	_mmu_notifier_range_init(range, start, end);
+}
+
+static inline void mmu_notifier_range_init_owner(struct mmu_notifier_range *range,
+		enum mmu_notifier_event event, unsigned int flags,
+		struct mm_struct *mm, unsigned long start, unsigned long end,
+		void *owner)
+{
+	_mmu_notifier_range_init(range, start, end);
+}
 
 static inline bool
 mmu_notifier_range_blockable(const struct mmu_notifier_range *range)
-- 
2.56.1


