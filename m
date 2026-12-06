Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0BB9606A683
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 11:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ifzDIwza
Received: by kanga.kvack.org (Postfix)
	id CF28D6B00EF; Sun,  6 Dec 2026 06:38:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CC9E96B05B1; Sun,  6 Dec 2026 06:38:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C06176B05B2; Sun,  6 Dec 2026 06:38:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9FD8D6B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:38:24 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E9DCCC0778
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:38:20 +0000 (UTC)
X-FDA: 85513359960.28.2EACD2E
Received: from out203-205-221-155.mail.qq.com (out203-205-221-155.mail.qq.com [203.205.221.155])
	by imf21.hostedemail.com (Postfix) with ESMTP id 4A2931C0004
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:38:16 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=ifzDIwza;
	spf=pass (imf21.hostedemail.com: domain of 1045704958@qq.com designates 203.205.221.155 as permitted sender) smtp.mailfrom=1045704958@qq.com;
	dmarc=pass (policy=quarantine) header.from=qq.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796557099;
	b=ia1LQByQGaGwAU8fScV3Eg3WTH90KYdMysW/7NymDpzMMBNLvoQ5Ml80fpNptVGR+8ywDe
	rsBYQo96RZofTfLvlrTqj4Fx6tnGqD6qj7xW2XPZ0DN4rgXdLTa21MXbrafwVWQp7dR7fS
	Uw00omwFTYRpOy6d71fD+PWncLkLweE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796557099;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=qdehj/L3ebN1waede3l8y24rzG4BNc/HyS2W4dykPcY=;
	b=wvOt5KyY7pQnx8xuiT4w24q04Yzoj6w2V6cLpKFpBSiGgj+0mA2/YzyyutFbEcBm+9Fass
	OrBcCIVaSCtPqw57UFfKp1erdlR0j+sArU6aRIwjVwwNh9T2i1mXkhqxTv5cWnb/Fdfibm
	1/RY3bDz2ohuc4zK65tB5KSeIwuATHI=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=ifzDIwza;
	spf=pass (imf21.hostedemail.com: domain of 1045704958@qq.com designates 203.205.221.155 as permitted sender) smtp.mailfrom=1045704958@qq.com;
	dmarc=pass (policy=quarantine) header.from=qq.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796557090; bh=qdehj/L3ebN1waede3l8y24rzG4BNc/HyS2W4dykPcY=;
	h=From:To:Cc:Subject:Date;
	b=ifzDIwzaALGwziwkHW4plO12/cUI4a/Y74Wwe6aem5yuBLYCiZu5kl5VWDjyb/8hY
	 UKqcaG0EYGGWYQAQMq7bPwlRyCddGqe4xA0SyJZU3gU9am4CFIrDvzBImF/azsyYEg
	 MkIT5m4/vwVMQFCgrygg3Hkez6jbNReHx83SY5To=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 98312459; Sun, 06 Dec 2026 19:38:03 +0800
X-QQ-mid: xmsmtpt1796557083tcs6gmkju
Message-ID: <tencent_8B77365D820A03A16DF87AB48716BB531C07@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNzn4NIMJdFeCJeM/tY8aw20LEaycwIs3gOxaYo/K0ewQa4mr2jyNP
	 ZictNByAZYCwcOYhV6BoIy2xwHTZId+NEc9C7TUUHT72cDs0+CeGbfJvIYwq97MCwqH+gCWaNnTU
	 GqRJ61XQys7eFmnR/JlB6nOke4Ecd0eYL66d7v3xC0uZ+8kDoSmgEwKjZnDgRXkzw4+vkuYjaoLd
	 WdA6AyZHHyZUmybbQyv1mPTCeqbgtlryAut0QXWQBGN26mM3bVHEdRnoheDRV7/8IzdrFUPyy+ii
	 ag2IthreCfneLi9WpFC7UTF+OGZ49+38OfMMl5mq/NKH72aHM/Bl6YdVu7juxeCQgS56Soersuhd
	 4aLtqSFS2Cz9+dnWVolIU5slfLj4qKTBY9UCUJl00OFKKelHRxYvi0o/lazVEVSlhxaG1LE8fays
	 1pztcUi0p7vXwxmwtXsjlrHuTXeD2bzxqa8whOS/e8rDh+WzHeDIeZhDAqT+wowCrqbBAx2kfALv
	 hoE4HqZL1X3phZtl5Ca9IKdX0dumB2+U0pJe9QsfNdQ6qgZrMmM2t7cRBvbu6kW82M0+t8+ckgFW
	 miSm7CpBbaK0JCLhm2MZlKR4cBpUd4Ns7x9xoDZ8V6ncCmYbJnpRrzzdM6fvpTCwcEbmaemDCV41
	 DypdA0fUTKUsTRavtbEGjD0kRMUF3BboIOY78saETDaey9lsDaU5AvDfLU++kcQqAZElOe7OdG9w
	 i3fJ+Wooce4CcpToZpLPndxgPAyn8KUBQAQQ3DPdgSGJMJ70/lKCPQS0vNj1Muc3etZTw7nSNA+k
	 hT+5tAroG/EkqwphtTeJR5XJ1RKx1/Fbfn9Mz5URlKSxhXu41swCdSyk/71J3kjQ+KgAD/o1e7OI
	 qIDBbcaoHQlGr7EDRPbsLCvEAWDCxTpLHxm4eMhDjcanAj30ji0FHrZcHb9rz6qRtrhUeTKaX3JN
	 WqKwP2MUA5epv5eFBMqAp0V2OonvmkxsqlkkbM6b+RYdvPTMMx9cn2h3oKxELdaKNyHtmL+1N4tk
	 5Xl3FElICFFJSSUFsH7zEhMPK43Qfe4I7sTVuXC8ACFxvmkAUmYTwqesGMJyo=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Jingyi Sun <1045704958@qq.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Jan Kara <jack@suse.cz>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] mm/page-writeback: avoid 32-bit truncation of balanced_dirty_ratelimit
Date: Sun,  6 Dec 2026 19:38:00 +0800
X-OQ-MSGID: <20261206113800.9749-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ff3ty76r9w44ps5sg3r6j9g9iinohfb8
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4A2931C0004
X-Rspamd-Server: rspam01
X-HE-Tag: 1796557096-833944
X-HE-Meta: U2FsdGVkX19CRZr7hrSJ8FMs8/2X1rJl0HKiHrOlQ1PbC+WrJjgk2BUY43qoQAYTpXiWWlSd+E9zKZiHSlwitLzPB3TgcpKIP3awrrTlGxmqtwLJjX0Am56UPDf9IKNlT1ZVzMTeP8Z12C0XDeWZF/9XcziHdxi2NxVIYGhm1eOPCWqqiNt8u16MssjGYUmIplxerZM/Lj17yxfuE39AdDSTjA/ET1+LGvyzLlkXRJv8e269tRydN9omXNd9ZwcMbR6S/HHOoxxRgdY6S8IR4O2ZNOIEvJwFI8pHzAUpVlxI0yFf7rhiPCAbJ19U0n6VJZ+7pkk9T+YvYzDBOq3t2GzM1/VS7L4bhhzvyF7VqN2AkbkXYpTvRepHVFWnHqwrsneG7RFUyiyADNq6AImxsfuVK5bviPm+X+fOmoMZ2yp3qfJJ8hfG5FZdh6xwxZHgLZI9NXOkQFtLi1xucDi4XDbs+oYAYwj1fRZKeN3rYgGlOC0tCexwfStf2xho2w7+ZxWnQGSQW1W4VmsvM9+/I5mV0YDSrSNaraZ4BOICJmtzpwzEfhwbEoTndwxk2rSDZA4s6qGKwWentn30SZv6fPRvwDfR+3nI/Yr9DvCSVSI9my+iHYJV6lWMAi1S7WKFm3OECxIRviVLV6SMeZZTZ43pSw7hEmt4LUjIJAg0ZSXvbv5g6KykEAnxGfKKI+xa3w6/SqfifgIzstA3ceigWPBSbCo9VnVCCFdIePyo3NYfi6hQ7mCJ4EITmm1L1tqEWaWY6r6jm9ti7L75vkL9dER+7/PNuSb1MfvmAea16E4DI9EC2kUwPQ75KR6CsmFEiLTTLT9PpZfX4UufmWjyZozK6JGu/e0b/5FreLa24RdYTjA2fToGTRB3rIZJbKoDLFNmR9IcA/PfcT3porUVtcfXE9+NmACBX/w6gj3HCKqsn47x7VmsfCYYnccvJF6Jty5q5zajnz0bJA6OLsq
 eNN1ZZnu
 hRTRTrDJRBeSPIyFAOiTln0kioqfBolHEEdFMgaV8M3XlBWycb5ta1hMjrVwYLbgFLE5ONF7HWQsz+Oj2gDguUoEI+zdSAJmq815GS4ls+C1g9pgeICii6/lnCymV5kK/8u3hF0bCX4jorXolMYKgp+Ct2F3xGVpo5tg3Icxwjw4vkGzhKKkYj9Bfyya7CNqprsPV1dC+cJBKcclyUxaQqGtaplt2D3sHJcxsvnXLGhkwlWjf9YWjhGLIeAE/guTV65VSiYgF4eNhddRBLPJbZIsTDi7Sgwj5cSY18JxU/aGx+Qd1khKOFf+0e74Gtlz3fqsMuIThWD1F8Y7BLJBBlp4nt7l/fbInQkNpaW8CZJ76SKbRhFWJtYqYyN0T6fjtCQOalDylZxH+hPzGpxMIGscHADujYUXjhGdpc8N5YT+6m1kQaSpxWdyxAZvcqdzq1XnndT0sakDeccH/x4/pmiQQ6yFQ+5qOApZDlRzMKOfjKlk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In wb_update_dirty_ratelimit(), balanced_dirty_ratelimit is computed with
div_u64() and then clamped to write_bw:

	balanced_dirty_ratelimit = div_u64((u64)task_ratelimit * write_bw,
					   dirty_rate | 1);
	if (unlikely(balanced_dirty_ratelimit > write_bw))
		balanced_dirty_ratelimit = write_bw;

Because balanced_dirty_ratelimit is unsigned long, on 32-bit architectures
the 64-bit quotient is silently truncated to 32 bits before the comparison
against write_bw.

When write bandwidth is moderately high and dirty_rate is small during an
estimation interval (e.g. dirty_rate == 0, making the divisor 1),
(u64)task_ratelimit * write_bw can exceed 2^32 (starting around 181 MiB/s
with pos_ratio == 2.0 or 256 MiB/s with pos_ratio == 1.0 on 4 KiB pages).
If the truncated 32-bit result wraps below write_bw, it bypasses the clamp
and stores an erroneously small value (or zero) in
wb->balanced_dirty_ratelimit, distorting wb->dirty_ratelimit updates.

This was verified on QEMU ARM32 (virt, cortex-a15): with
write_bw = 131072 pages/s (512 MiB/s), task_ratelimit = 131072, and
dirty_rate = 0, balanced_dirty_ratelimit wrapped to 0 instead of being
clamped to 131072; with write_bw = 200000 and task_ratelimit = 21475, it
wrapped to 32704 instead of 200000.

Clamp the u64 quotient against write_bw with min_t(u64, ...) before
assigning it to balanced_dirty_ratelimit.

Fixes: bdaac4902a82 ("writeback: balanced_rate cannot exceed write bandwidth")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 mm/page-writeback.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/page-writeback.c b/mm/page-writeback.c
index 0694ec4098f6..e43418af3c49 100644
--- a/mm/page-writeback.c
+++ b/mm/page-writeback.c
@@ -1379,13 +1379,13 @@ static void wb_update_dirty_ratelimit(struct dirty_throttle_control *dtc,
 	 * the dirty count meet the setpoint, but also where the slope of
 	 * pos_ratio is most flat and hence task_ratelimit is least fluctuated.
 	 */
-	balanced_dirty_ratelimit = div_u64((u64)task_ratelimit * write_bw,
-					   dirty_rate | 1);
 	/*
 	 * balanced_dirty_ratelimit ~= (write_bw / N) <= write_bw
 	 */
-	if (unlikely(balanced_dirty_ratelimit > write_bw))
-		balanced_dirty_ratelimit = write_bw;
+	balanced_dirty_ratelimit = min_t(u64,
+					 div_u64((u64)task_ratelimit * write_bw,
+						 dirty_rate | 1),
+					 write_bw);
 
 	/*
 	 * We could safely do this and return immediately:

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0


