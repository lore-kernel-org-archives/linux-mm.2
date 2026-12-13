Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2E0E606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 22:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLuyE1/9
Received: by kanga.kvack.org (Postfix)
	id AE4316B00EF; Sun, 13 Dec 2026 17:01:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A6E6E6B05B1; Sun, 13 Dec 2026 17:01:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9361D6B05B2; Sun, 13 Dec 2026 17:01:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1EBD76B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:01:55 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A9D771C3F34
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:01:54 +0000 (UTC)
X-FDA: 85540332948.04.14978BF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 1521F180015
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:01:52 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="fLuyE1/9";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797199313;
	b=ZE0I0JVxS9d80KZfAezsKn0pfLNBiWST5a8tp7MLzxjQkEyeHmUzVI979uAHMpRsj95VPm
	PrDLIdedyLRssUcUsCPvJZxvbIRidiEgi5xRLtcmVaLeF+HixsaDsTSCoXLIsw0obvX+3+
	Fj/Ol0bRxSYfLGJzDOK89G6Mvd6qyYI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797199313;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XM6rxCFN+TckbMjkjjY6ViVlFU86P6p4J0XzKYcgfE8=;
	b=c67x8Eu6WPYZdIXq+fzfD2NZPXA0Y1pYaZoL1Dc4JxpeKMA2VScp6dXuS/Sf4mXuzFxA89
	1Shi4Rg/AUR/puwUibgC6tPeDJTbYaUSBIPsDgyX92JsYTp2gtuFvVuCn1JzdALpaebbMG
	Cg7y2jEp0kLiRS1tulU7H67IDDlC7vc=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="fLuyE1/9";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EF49540452;
	Sun, 13 Dec 2026 22:01:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7196A1F00936;
	Sun, 13 Dec 2026 22:01:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797199311;
	bh=XM6rxCFN+TckbMjkjjY6ViVlFU86P6p4J0XzKYcgfE8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fLuyE1/9U1mORwLrLTXzsf9rhEk49vagFCQYZbQgUxnOUtUuylkSjB+OVZXA6S6hB
	 vSuxs9mMZ5lkC2E7NwikRzrahnNr+Hq00x7lXcY6FUrTVT61x9VkARMbvwBjN+L8lz
	 QYPJ97g9y+C3qXBH2iK80pIv3O5dbc1LcNUY3LL6RweTAS8X8celB4KxOZF0VQWE0b
	 RV9auiBXnL6tKnDTNiq884rf4M4JRjFwsaCHCPiwC87jUJ8K1JLPYaAIn5/gRXFL3R
	 rzJbyTI8DNuJeAP1CWy5HzsbBKGl4JO87J+e1/qkY2Z8KZ16v7Z05x8MyeAsP1wa5L
	 DyGC2Jv36UVRA==
From: SJ Park <sj@kernel.org>
To: stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	"Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 6.18.y v2] mm/internal: define mmdrop_async() out of CONFIG_MMU guard
Date: Sun, 13 Dec 2026 14:01:41 -0800
Message-ID: <20261213220142.7760-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212202418.664587-1-sj@kernel.org>
References: <20261212202418.664587-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: qwf8wiemk3y1yqj15tqofgd3ryngqwbw
X-Rspamd-Queue-Id: 1521F180015
X-HE-Tag: 1797199312-458711
X-HE-Meta: U2FsdGVkX19XqYtrwTaSyRhL+CiObpBnH4AGRsOH6wOlWJ4HQLVKzx1V7++kjr27OBT16vsO16mVIOotdqdSRZV9x3fDhifjiOtmkwiO2XgcbMT2+qRU/KF/YXTv4fw6H1yly4NTLn0rmiaDcjKxDKPXae75LvoYVcJ0aQ92apQQVFRqyfo7Uw4OyskMdRW8d+o3QeWMf19kD3wF+VatGtbbDrFduOSNZrQch4rUvDDlD4PMkx1YpDb0P6SVyPAMg2ycCfs20JGGoRPc6rFzZ3F7uA0yuA0tv54VqjzX7VhytjtiaFJBHVfnnWB9Tx4PbAX9XX2GsWzG+oIdkFHK5Xo+xxbnFIZpHrq8pQTib6RsE7LGE2gWhgIbV7Dq4NfVYK/4L0Di8gv0sn9r+GzBzoEnX84NbsbvuAwVCKoIxMEZlhk5G9ReXENWU3VYIfuHTzcFs7icDq94OpBHJXrwrCrM4GHqgTGbbeDKLU/uHbmwfpDjF9VXUf/NrS9o98x/qBEEtFc0KQIRzFldUnQsPTtWgqCNVy89KBdwW9XJ+Wyc5xJbPYIVHzrLXaAwJKWxrDt23y/M9wscITUGh+F5FiBh5+UpneCSFl8IzecGl24e4yHE1Bz2xAD85MPy3EAY8CExS5dILJo7byGkKXOflbNOuRq9U4hUHdmw3lUEDcM50kE5cJWWszqrh9/jC0Q1aGMWcSO1KAFqQDFyTymxewQz91bM+GlFm/5HsdOTM7k623J+5mjoKVZamuZLyJ/kxl6hHv/ML1UDEp5uLgkhLI3mKA2Rm/0/Dn/8vDrsfHXLFYY8z7/dWXZshbBg8WQASonETz9H4JSfOZ+sTJ30GqBa8Buk79V7CTgdS1940IQyQ9QoCwLr6MA8+1KnQJus9cl4+kzbLYOyZbQ4gE3NK53J/hoRaxa79XU7jDTkP7vwikiSxsovCeL+OosrzN13832tIXyGdQ3OAe9Emrl
 kaUNVhS0
 smROKKyIC+S6brQUZ+HJwePAPZSqPfnMsBX6ps7gw7nQ1RHutBprDsmdNRhVokzUMgXjMFMqK5LqAXkDyuiFyn1+fapjZagyvPiU3ln0Hp//2ZlGIAXazgNiD3Dkw70otMFG5quuT8Lh2KEjze73jvjxqOH/8/whLKCAg2hoEnKUrPWbp+HROiknAip7NBJeZvGyyoE6XmJGB3g9sdHM6unxipiPuydfhQ14dFn9CCtO9ZVfCvMXgUWr0R8HVDshA8SMMhfzj/46hS5JpHa7G5Q9kzN6K95P317YwPYNelaTJhRcHeocMaA3RT3GHgRRterT79XfIokqZaluCYV8OVSxt0XJWOBvVYnxlSn/iry+dXB+OKppRs7OuIsIXIee2lj9bUyJE/JtuxQUx/ZAHXeru2nC6Svnev8ePAtPrQe8n6XfqhBwrMLlngvrjQTtcadKJQV4tVhV+LYWcGMKq357Ae5PzT0qNVfk4g0tm1BLPO7VE/3/2FpnzO9DzOjFSpxe0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 05ba2b7861c2 ("mm/vma: drop mm asynchronously in
vma_start_read()") on linux-stable-rc.git fails build when CONFIG_MMU is
unset, like below:

    kernel/fork.o: In function `__put_task_struct':
    fork.c:(.text+0x7e2): undefined reference to `mmdrop_async'

Fix by putting the definition out of the CONFIG_MMU ifdef scope.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/mmap_lock.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index 2b2ea9507a63e..347380a2f835e 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -454,6 +454,7 @@ void __mm_reset_vma_seqcounts(struct mm_struct *mm)
 EXPORT_SYMBOL(__mm_reset_vma_seqcounts);
 #endif /* CONFIG_PER_VMA_LOCK */
 
+#endif /* CONFIG_MMU */
 static void mmdrop_async_fn(struct work_struct *work)
 {
 	struct mm_struct *mm;
@@ -469,6 +470,7 @@ void mmdrop_async(struct mm_struct *mm)
 		schedule_work(&mm->async_put_work);
 	}
 }
+#ifdef CONFIG_MMU
 
 #ifdef CONFIG_LOCK_MM_AND_FIND_VMA
 #include <linux/extable.h>

base-commit: 7493f3943d0d2200c16c8bb0f74be2463dc094fd
-- 
2.47.3

