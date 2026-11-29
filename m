Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64010606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 07:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=EIljq6UY
Received: by kanga.kvack.org (Postfix)
	id 6BD8C6B05B2; Sun, 29 Nov 2026 02:01:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 66EDF6B05B3; Sun, 29 Nov 2026 02:01:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 55D116B05B4; Sun, 29 Nov 2026 02:01:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E91206B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 02:01:15 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 60AFD1402D1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 07:01:15 +0000 (UTC)
X-FDA: 85487260110.28.79005D2
Received: from out203-205-221-239.mail.qq.com (out203-205-221-239.mail.qq.com [203.205.221.239])
	by imf04.hostedemail.com (Postfix) with ESMTP id 52C4940008
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 07:01:11 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=EIljq6UY;
	dmarc=pass (policy=quarantine) header.from=qq.com;
	spf=pass (imf04.hostedemail.com: domain of 847807867@qq.com designates 203.205.221.239 as permitted sender) smtp.mailfrom=847807867@qq.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795935673;
	b=7e02Jx03qMhLfg6Z5KatETdgAOzYkZAoOnfwYN25iZGf7hkeHudhG83cbB0doLz7ahwedn
	kjy5fXbF0F4N0sSQYCyaDLx08uKPQG3mMTA7177bTLv7q6tWOgwEAm31aBZx9fuqI5qWP2
	K9JUm5zYtTiS8A6zbz9znMaJWcql8wg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795935673;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=/nxyLlhLJ93kL9oTFhm5f7fN9ls36IONQQMZokb3wCA=;
	b=OmqR0kKeNUYay3Tv2EbvduzGAbrq6kfcP9+dfkDpXX2kiGVTBhw1zo8Ojwwxt4HjVi2czA
	D2JuIfjFDPeq4tAiWyQwLe5KF0X+iy6y3opsyvz6nJkuY2Ukr1a/mTnE1lN/bCK0B3AB/v
	G+QVOYuNY4s37vzib48fKYrV/+kTTN8=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=EIljq6UY;
	dmarc=pass (policy=quarantine) header.from=qq.com;
	spf=pass (imf04.hostedemail.com: domain of 847807867@qq.com designates 203.205.221.239 as permitted sender) smtp.mailfrom=847807867@qq.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795935661; bh=/nxyLlhLJ93kL9oTFhm5f7fN9ls36IONQQMZokb3wCA=;
	h=From:To:Cc:Subject:Date;
	b=EIljq6UY8WCa60PJZDEuGEx2rAzvucLMKrOMMKcPCxdrGCRLRRHnCV0CmzJbtTlnO
	 OiJ7jeg2udDr54cF1z2zYTDSdBjWnilLPPVWkDI+2HnUjxmE5pSOtVCefTkLNcgLFb
	 zodzjMCMAXuHpUCtjOSaakAPrtTkD+rCQF9FNndM=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 3B38EA4; Sun, 29 Nov 2026 15:00:59 +0800
X-QQ-mid: xmsmtpt1795935659ti120defk
Message-ID: <tencent_26261313EE14D2462CBFF2E64D2AB8226208@qq.com>
X-QQ-XMAILINFO: MH5d/PVfwqP9TVmtJ4Lzf6vmHcombwcVwGep5kavS2trDFo6NWfoM0fnukLdrX
	 aW27GKXlQmBCJ1QJIDY9RhmWXQJCac9bH13TyRqyhRG2Tt4tlobJtIhmik1k7F3NHlhaBROt3I37
	 jCAzRt+jaie2LJ/kPKSqATtEmliY+FXqNIXPCGgM/WG3xhpE+jsXbuZ6D/DNcw1vGV7NoUv1R+ZE
	 a7kGhWs2BvxlrtuOY8jKgnnVRcBWx4gSQ+MyXCcL6p4Er8tlFm0BWHYusu6+kxbI4pDti7TEdZgl
	 uFTml+5VEf2GiicPz0ztvPtbCXOeDFQukI6nhNyXe7k0OJZhv97vwfVL1OcxXfbQsXJr11tqxIgj
	 GEI3ZBKv38UM7B6pioSwva12LbgzYkY1QaN7T1Q+n8PWDr0Z6EVaBvzP5nmnkQSxMxO81g5xxWmc
	 RbBXr88EDdh3IYCEKB4PQ0L/EnCpTKZK53jjJ2mq6ulFKmO4nE+GEsszS4wMfmEmk4sBWI1V1zmM
	 YEhpDWbS1uCQlXyUTl2fhomm/PC+GvldnmjODs1vUu3T2SWApnNeMUi+qokPTWlQFU9Q3hrEVe4B
	 lrTzgZfOFgHZ55mXeKDIjyfuEzgbU4w9mbJCsqOxUPOTHf1RvsDhRMtJwVgvQOsKZ488yF6hYUnF
	 I7xSQUlz1hOH7gOMg3CYAOeWjz/QZCBeActF0h+JALJZHkedvDuMujkK4gzlqCwMOv8msccQI18q
	 1KGwfOqco8sHKpkRpPEa1WQgr0ctzScM87wV8SocSYO0HJiPmFXsQX0/+y9OCM59ff4aUph5dmCa
	 3obUd2Y6DGIu323j1I3Z24wMWY0dI6FSWHygDeOCriYE9Pw4r5t7Frkh5FNVoWpUr6QXwf1hATP7
	 d7zGMRogFaOJ/5893FdFIt1sa8eszzX8BOs3TMCEfc8n/uACyxdsLGcin+9yy7qhLTQ1NnZwdPE7
	 rAP4DTdm1vzI+WpUPxOT7wo2flT3PmCAhjk3t4MwRIEJLGi6tXtwIAXE34gzo2X9ge+KNecgmPu6
	 mwAKXTUjZxstgk+rb6BPghXe40ai+bTEnrKgb141ybIfI4/rozXb3J9m7Amcs=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Shuai Liu <847807867@qq.com>
To: willy@infradead.org,
	linux-fsdevel@vger.kernel.org
Cc: linux-mm@kvack.org,
	elver@google.com,
	syzbot+cc64b6bdf649b54047e0@syzkaller.appspotmail.com,
	Shuai Liu <847807867@qq.com>
Subject: [PATCH] xarray: add READ_ONCE() in xas_find_chunk()
Date: Sun, 29 Nov 2026 15:01:00 +0800
X-OQ-MSGID: <20261129070100.1012888-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 52C4940008
X-Rspam-User:
X-Stat-Signature: e8aoqes1mfjoaio4nrjaawufkio9h16w
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795935671-535798
X-HE-Meta: U2FsdGVkX1+t7MUqBy5kbAT9jK4Wnzpd7noognIAPAEedOE1PPyYpatiFQU250ePsrJLUck1UsgYYignSHknXpQjYXyf9ZCNjcPcvUTtqn0ZAxphLfZhSL14aqHrqnQdkA3Jy6x5phN5ahwzOBxca4Sr7Oa0vJbwMWcy3gqRhhg0LmTJcUajmzlrl2aA4vR/JfKSMXuLiCVE062r/kh8HpVCfthTHzHvbt9WYtXHAvu2/FhkPG1XKD61NtlMPNRTfJIqy2ykv9Qfbtbinv45QgXRd85Q7UFNTdef/v4PjCg+bFzo0VvEbiZ21JpwKhlNelVACEP9VVS/E0RBAP7ScjIV7URv9HdqVxPRu0yWmXgF/mHRuFq2TW94pLhllob37Ou/AXQgaubRvAaL3q0dR/nSL+9R5o4lPujITOHlNQQVYVTgX6n43oR04nBZKkSEj6jvMqiZKZzE671gqJ1sDwdncxeW8z3CwuvRoseua8u/afY0k+U/tEcvrb/9PkdWpAVJa1jsd9MZ1Kbb5oQX+KH7zFtX1AWOJx+O7xKmhYH9yYj2RzX7UZaQSBj4wUWH2I9X4Ju7/DM6qwZhYpg1y6KZeuM+mhAgZeVbrCAFy6DdPSgmqwDWC0NNaM0UQiCxHWrwEv6CcLZzPJ47gUNOH0E6q6sspbFJ9HR25Ao5MpHM8lRwcHisvMBT03OhDTtejxEBflfs/4Dp1KpushOdGtv3o9Qye32xrvqfXQiepMkeL9rmKH890RP00A1vRF6NIR9PRDoTWE7LQDFGn8GcJKS/lxZhCnbxd1veRw7OWfgi60asnkLRa5xCooQmRn/4VEgabEccQmKk2NNJCd619+dxOr/xjvbNscGU45Nn7NunfedBt7PA9Q2MvVFwUlvT/S/aLeDPgcQ29b1y7Ja7AEwu/EDTIq7z4mEkyHkS8+AMfPClzKaoz+OEEE6up87gN47J039AHdlkRTc62P3
 f+aWA5/r
 y8ppg9sdPH2XSM7sFH+z5sRX3VOnycRC9J8HkrLkVIe2BHbsdkc0CbwBV6F6nS7ye/fPeUjwgS32KfY1GSH/O1EU3EWe73z7cQOwWqevSzYmAPiUB+wO0ox4XHB2j/bi8LXliYprGm8yALgBryqF7Dn3kMuwjzYXU34MZkcNSG94fZuu+vs5ZQL3DwYhX9IoyMRjA3HIi1M6Qe9pFeBGU1isib91+ufsHVtiVui56hOQ0mxiqxjwC3LS81ZzzOc34me+puJlKlzxUwjRokSvu7JehrFtkgzUCichUzgSsifHw7MqXxr6IqkpChHbuk4BpiJl4rdmVSj660CAHEF24CaMfMQGeesfSzUskks27Sg9NOWTQKsg74ntorYmtKDlDOZuGki4+whif2A2Q4kuqG4skKY7xwz73+ynK6In5FwZwKp4Zad3tFHxQ6tL0P5XVMgDWG/qfTgKzQU2FNJB6l3TD+CMlM+gfePX8nPom5kk5N34lzfrS53QLo7zn7UvVxKocXbFwE9YUaDsvRXu9mLCq9o53wKGR78mMVQPMgbAYR1xMWYKunyU4Lko+hbYUIxjauRInvJcoN3vnYTbBwLaJS20Y4lFj3NUJLqz51l7ncLao9kgRQ+l8v6WLx5NsiE71DK2S3TftY8dbL0Lqgx8nyci4PFKcKoUGmvkt1T5hF9L1I7YiM6+7CiaRqifc2ANLDUR6zaM3PezPx4o8+kM7h6XxJzXgpduE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xas_find_chunk() reads xa_node->marks with a plain dereference while
concurrent xa_set_mark()/xa_clear_mark() writers use non-atomic
__test_and_set_bit()/__test_and_clear_bit() under xa_lock. RCU readers
in xa_find() -> xas_find_marked() -> xas_find_chunk() call this without
xa_lock, so the plain read races with the locked non-atomic write.

KCSAN flags this as a data race, and Marco Elver notes the failure
scenario is worse than benign: the compiler can hoist *addr into a
register on the reader. When a concurrent writer later clears a mark
bit, the cached stale value causes xas_find_chunk() to keep returning
the cleared offset. xas_find_marked() then loops forever looking for
an entry at that offset under rcu_read_lock().

Load the marks word once via READ_ONCE(*addr) into a local variable,
then do all bit operations on that snapshot. This silences KCSAN,
forces a fresh load on each call, and prevents the compiler from
caching the stale value across iterations.

Reported-by: syzbot+cc64b6bdf649b54047e0@syzkaller.appspotmail.com
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 include/linux/xarray.h | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/include/linux/xarray.h b/include/linux/xarray.h
index be850174e802e..8c898b846bde8 100644
--- a/include/linux/xarray.h
+++ b/include/linux/xarray.h
@@ -1744,19 +1744,21 @@ static inline unsigned int xas_find_chunk(struct xa_state *xas, bool advance,
 {
 	unsigned long *addr = xas->xa_node->marks[(__force unsigned)mark];
 	unsigned int offset = xas->xa_offset;
+	unsigned long marks;
 
 	if (advance)
 		offset++;
+	marks = READ_ONCE(*addr);
 	if (XA_CHUNK_SIZE == BITS_PER_LONG) {
 		if (offset < XA_CHUNK_SIZE) {
-			unsigned long data = *addr & (~0UL << offset);
+			unsigned long data = marks & (~0UL << offset);
 			if (data)
 				return __ffs(data);
 		}
 		return XA_CHUNK_SIZE;
 	}
 
-	return find_next_bit(addr, XA_CHUNK_SIZE, offset);
+	return find_next_bit(&marks, XA_CHUNK_SIZE, offset);
 }
 
 /**
-- 
2.43.0


