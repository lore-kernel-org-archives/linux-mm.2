Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF35B606A682
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=doa7CdBf
Received: by kanga.kvack.org (Postfix)
	id 6703C6B05C1; Tue,  1 Dec 2026 04:07:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 620D56B05C2; Tue,  1 Dec 2026 04:07:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C1C86B05C3; Tue,  1 Dec 2026 04:07:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 216AC6B05C1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:07:31 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9BB05160DCA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:07:30 +0000 (UTC)
X-FDA: 85494835860.22.2C97F53
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	by imf12.hostedemail.com (Postfix) with ESMTP id BFC1A4000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:07:28 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=doa7CdBf;
	spf=pass (imf12.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.215.172 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796116048;
	b=CBYbQkHD/Vm3pgHRp341ixjIkzEylv6gmry2O1RsltMGH4iut36l3qxUv4S6+aSMXfBFnk
	L5DYKYH1W8cnfZRX5cZcXTc5RRrt3ygkOKiczxhxFtxo+YwC2Icc7dGUnvf8vHeoTWis1B
	7/3zFouvY0r7ogCbJ1QlKe7gcNZyEj0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796116048;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=n40PetHNIXr4yFDXf3rsop5Fmf4xRUm4w6gEBim4yhk=;
	b=zZPY/OqvVU5a5ufqg3Y8xSTf5FAKGSKdF8n00dUVmeDkHfiUNnZMS+EGYH7CpHiC0v6Z8W
	A8ZY5ko0EOwx1FK4G946jTyPuez5HR0cJtFzz79I2lOq+WFj4nyCy/9m5T2X4OOBHVKK9x
	kxtGLjqy6dcUm2zs/v3q216sfOLHBJc=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=doa7CdBf;
	spf=pass (imf12.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.215.172 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so4918150a12.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116047; x=1796720847; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n40PetHNIXr4yFDXf3rsop5Fmf4xRUm4w6gEBim4yhk=;
        b=doa7CdBfXc5tLo0sADtLxA+EsvsZ6gQsEMG2RxIq1yUCo87YqBecOsNtIVXAMXPDw/
         tLnOF5yLPX6M00qei9v7OJLW6JEJstBDj5FgwsUy3Ndw+1M087ABAAtr1D+rUdgIypwW
         m6XXM4k4H7uXyCIEflB1RAQ1I+R/DMNs1U33M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116047; x=1796720847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n40PetHNIXr4yFDXf3rsop5Fmf4xRUm4w6gEBim4yhk=;
        b=G9f0nBPtenqLEdFYmrPGUmg/iNNZGjklnnTA1PGKO0Tc90YiOJsy63ZZCKuOKLDp7c
         yHPWEbyN2WPCoFx1RpqAqM8ll6rnrhjJ3LCjaZXlJJ3yrjOcQqlZBRXTvn5LZigrni47
         U6xqtj6XHZrxOhLRrPCYv2ulMWaF1cerRRK54WzxNp0NOtPVatvz2bDf+9DFuPVGBomu
         s3Qb7lVuRsBqhvmbxDKDWtLPgNvlYn5nbkAN3qh/vFbVYlXD3fmLHh8DUD/Q5IWJoOVI
         mwOpjZ/Zv1pSxogkLRZMTII9agmTEwdzP1BT4+YiY8MGqi3jLgV9zCnf0npbvux045cO
         g08A==
X-Forwarded-Encrypted: i=1; AL+hErHYcCSER5/FNWuvZNmN2r50LRTQyIsw5kwwCcxzHosVRVQJJR76BQ4hVPZNS/gbTQ2tNtUNOPnPiw==@kvack.org
X-Gm-Message-State: APuU4Z8mCPKT3ZtZ7XIQ2J2+P7/PNIkbEgLVR1DCnGtHvRpBGBO2qe4V
	l0AkbWxHf9E7+2eKqVKPgzy2ZwzJM3qiwRi+4YC0+HFVZg9crwTpCD6HREx16EXCpQ==
X-Gm-Gg: AZFdTZdoJqsqZMgYaYxmjNf1V6Slzl+ByCSuktpTWCw2ZjcMR1enszZ5ehovF7ZmonB
	TJZOMkELdwd2BS5ScOsE/ATohK1apoEVmbEVhrg6Lgm+aYFH0EXn8ftLR6xbqjaLeT1uHpbhTjH
	LieH28chvKYNDjg8gchMra+6TJ5mRMY3pHayrmewkNZaeiULtZetqElQyNtqUSUPBKTwPFb5ZC+
	k9PEl1/zuDU7C0MgiHCUrrgyYYbKt3uK++BwJVPSYbZ5VD/z8FloUat9h3s3h7Jzv2xMMgzuxcm
	k18xrbQQk1rqCSBcA0HUOnYGFviVQYVjlTQR04rrCzrgwQcNkfT7zVKteE495FOqSr1x1L9QNNZ
	7G4PGy/BQS8LdkNAurdT5b26adtTSYvcW7K6yc8Oatoi5nZ2C3JqiSac4FBxXRLP5meT3IUa460
	VzE3kTSbqDYZ9scyjRv2nop4V5RtfsW0t9HOK78j7t2JV377fpDp9umQEDgft04Xz7y/r5BeGNE
	+fGy1feMXDwMloFDEGz9jmeW95uEzyJO80SKE9Be90fj+i641uCuazNjBIfXyWGmX/gTERMjcTz
	aOCNIs+Lfsvds5XxCXGeJqn51zEyqCdVabPePkgOwmqE+FmUb7RndHGdIC3xyVItkzPaBX7fCpA
	CTaaH16aNN9A1quIMlA==
X-Received: by 2002:a17:90b:35c3:b0:3b0:9782:8721 with SMTP id 98e67ed59e1d1-3b41c946374mr32994281a91.36.1796116047370;
        Tue, 01 Dec 2026 01:07:27 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:26 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 7/7] zram: rename mark_idle() to mark_slots_idle()
Date: Tue,  1 Dec 2026 18:06:40 +0900
Message-ID: <20261201090703.1040645-8-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261201090703.1040645-1-senozhatsky@chromium.org>
References: <20261201090703.1040645-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: BFC1A4000B
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ht13gwt58iyq9rsjft6zhw7c9rew1c1y
X-HE-Tag: 1796116048-771842
X-HE-Meta: U2FsdGVkX1+cDU3v7KgVWMdjGV9txOdWbs34WL/MB4bNDib99aO81P0v6mzP4eky5Uh54wGa9wWdpKr58FR/ufhYZVDI1XvCU4ywd3Us+eroX+K6I6mLjx4Dsp0RDoOgIvfzQ3CdBp0kC9mxmjzggxgzwY42svU5kdfEW5wZtOjYyd4U+mVnqw1OIvXKx+f4flMB017KvQ6TYyysgELaanNTlPcROHly/hiutOwLGqS5/xWy80AAN3OsH2JQ+GRrnirNDXsZjezVYQwtDbiELUsYpsyrXjqBI8EpHlgz5WKj1XgGndG0zK12Vk1M50aPwpoxO6wK1+8mvd+ELDN3ExpRePcg3D8fZa6PzRN6grMoxLttN0JtKrh1jLHHsc19RnwrbodPlzUUF/IHELrIRDTsq3qfdPzEu9acGwuyw04VgVTvicB/4vSYkD1U5WUSU68zLmyJV/9ryme91lZdkJS5U5kBCMI7rEj9ExdjP2ocrwsPD78k5UmlZngQCOTqfvQDYqwlelwqfMGzkbteOMJO4LC2IILYejXaz0iTzTZBCXZdGsp17yluvGcSufNzFmlFe5DUYr26NWB8+KeSJlVaA5ZYxm53+cO+KfwOH4iMvDxjurs+HhfZRjNjgTDaDrGl+ZjVbjDW5y4CWnW3UdTnOiHcB3HJ6bmAU4QuHIVoEqJz+y0BSBNqNabgUOPW6hArF6k8952Lt6Nqb3+hdEktv25yn9y7KpGJjOoHZeH+DJrVW9lvMHvHL5HKAUQn7j+AjcwlPFP+ISpG4tEvCjWBtRwbFASuRKXb6j0WrTfPvHGNi/XJ+NTK0UhrAc0qIbmcP9PhVGfmLesC7mpwsK0wstHy4weU0ZExAwYSIbeNy0bDZ6/aLEhpCz1qMjsAZmPuFalA+865MkCdUxUyDq7dCq1bYwnzy2+yqrhZoeVq1DWcyTKGYewAfpxEsxbhmJtNPTjDfe6AZoY0lFM
 E5KOaMng
 eCWbXnm7oOtDF19icwvKT9DHUgqHh2Z4TLxPG3FmVeipBGEEvEa28t/zBTWkX2w8XnUfZr3fmIS2BWV+Y+QJK0kDofchQPiHrWP2gBXR0LUzI16RjXluR8AGPhdfeDELqKygJn5Wwdh7fRoFje3eVfS3Uu1hvlIZ1iu6hv3M6OnYAuoZeL3D1wANlwFw+RzMUnpqYaff6YzK6rJDYqc2V0FYE8hshDD0GyDpFw6SDQ3FiI6jOwYnGR9lNO7Kqaq4c6JwTQ5n+uj10UvqYa/eLxH4zIxV+eyodCaRWtbMIwLjsnO2MkdLZfzTKjLJzOGly76b7UfK4wtMUuGFh9kWyi1hL3tSTwAq9aBuRlHME7hY5HD+W/S3Hlde7IHQXS8mvy/78B2FVZmpz5i+QxXOzHF7pUPwjlXxmYxVOCviUq1YzDVHZUsfcHTX6ovWrbfvgiQ2SOv7SpRTjQT9YDGvn1CE/jWzXTRsVlPWOjiaFG1JLu+qoT972qWsQUBSJiuX1TJvvCKyWd1A1f9h+ikSY029++quJZkWtpc8GT9uVl2zInMl6t9F1XiRiscMkY82CzH/O
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rename mark_idle() to mark_slots_idle() so that its naming
follows current zram conventions: mark_slot_accessed(),
set_slot_flag(), etc.

While at it, fix up the comments (there is no init lock
anymore, and the cutoff check has always been strict)
and make trivial coding style tweaks.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zram_drv.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 6a48f11b26c0..36873b655d66 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -429,10 +429,10 @@ static ssize_t mem_used_max_store(struct device *dev,
 }
 
 /*
- * Mark all pages which are older than or equal to cutoff as IDLE.
- * Callers should hold the zram init lock in read mode
+ * Mark all slots which are older than cutoff as IDLE.
+ * Callers should hold the zram dev lock in read mode
  */
-static void mark_idle(struct zram *zram, time64_t cutoff)
+static void mark_slots_idle(struct zram *zram, time64_t cutoff)
 {
 	int is_idle = 1;
 	unsigned long nr_pages = zram->disksize >> PAGE_SHIFT;
@@ -455,8 +455,7 @@ static void mark_idle(struct zram *zram, time64_t cutoff)
 		}
 
 #ifdef CONFIG_ZRAM_TRACK_ENTRY_ACTIME
-		is_idle = !cutoff ||
-			cutoff > zram->table[index].attr.ac_time;
+		is_idle = !cutoff || cutoff > zram->table[index].attr.ac_time;
 #endif
 		if (is_idle)
 			set_slot_flag(zram, index, ZRAM_IDLE);
@@ -497,10 +496,9 @@ static ssize_t idle_store(struct device *dev, struct device_attribute *attr,
 		return -EINVAL;
 
 	/*
-	 * A cutoff of 0 marks everything as idle, this is the
-	 * "all" behavior.
+	 * A cutoff of 0 marks everything as idle, this is the "all" behavior.
 	 */
-	mark_idle(zram, cutoff);
+	mark_slots_idle(zram, cutoff);
 	return len;
 }
 
-- 
2.56.1.839.g22a8290db9-goog


