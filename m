Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39F66606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T66v7nqe
Received: by kanga.kvack.org (Postfix)
	id 3C9D26B05E6; Tue,  1 Dec 2026 19:18:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3539E6B05E7; Tue,  1 Dec 2026 19:18:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 21BA96B05E8; Tue,  1 Dec 2026 19:18:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EB3646B05E6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:18:51 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D50371C1A83
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:18:50 +0000 (UTC)
X-FDA: 85497132420.12.6572B23
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	by imf20.hostedemail.com (Postfix) with ESMTP id 22B141C0011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:18:48 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=T66v7nqe;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of evanfengff@gmail.com designates 209.85.222.181 as permitted sender) smtp.mailfrom=evanfengff@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796170729;
	b=vS7bkwQSV4b4ds0nF4zw312QUoVQ01uT30dlImQN95qUAJs1Lt5nCTOibmDMZ+2RAWiY3L
	yabhpToOBTGcoZGUPRBjLxqsglLUU9awKHLo0drZGF7YgJiJ1Bs3NVLJzcLINjzVMLue3A
	TG/yxljRDFd2+Qq96Wj4L2J8u/93RTE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796170729;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Zjppr8edwMgUNYoTPhyKUuuSg9kFmKWkAKGEqQ2bgY4=;
	b=M4YystLXMXK1EKJw+Sekwl65Gsp5QAEJ/lLgk43sKeI3V4K/AaDw1kiE6EYxKBbJShVrBt
	Hd2EqwYgG2+E7P5ozdwAxHbvYF0cqMK4Fvs4QSVirDWSKyr+3H8y+ka5OS0weL38QCsXr7
	M2+A32OoSYWKmijcQtpaoCnc6gA6/vY=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=T66v7nqe;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of evanfengff@gmail.com designates 209.85.222.181 as permitted sender) smtp.mailfrom=evanfengff@gmail.com
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94961ed97bcso1209587785a.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 16:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170728; x=1796775528; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zjppr8edwMgUNYoTPhyKUuuSg9kFmKWkAKGEqQ2bgY4=;
        b=T66v7nqe6lDjwTm6WsLSgFi8oqAEnkPkPtbzPN7SMLxDdQFnl6923TKIFvZ/tpPxTE
         lAsNAzffur3aHtm7RmMfqKIB5Xb9fvKHGnmiKATGlme2jTmRW1/bsrl85pgPqVvpgVxd
         +2NdKH4pYuOXwPwLUF6ALuCptom5rpeKbSN3ps1Y6I4WfzJ4pkxDW+UAaEcJpFODSkgg
         lgjnv+FbnOfn9lKes+AaTUaIsQ658ZoqpF804e2ThHSZUsTWJE9bSGOzheBBLmsOYYVq
         FkY2ji/sN9SQIy6xTh9622uXB51VgRzqpbbeplmQwZxCgCCtPz5hR2UHsNFcUY7Krz0r
         Ap2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170728; x=1796775528;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zjppr8edwMgUNYoTPhyKUuuSg9kFmKWkAKGEqQ2bgY4=;
        b=eJg6ni8AM5x143CqYBMBqfqmMIiCxeAxOcoE00kbuPonhjSZTxStPpQisS01UV787d
         YFDDZYkvM7b/uGOm27r/PxIN64kqDagjSHKf8rBImeFd5ixqBytDL7XppfZiK6s8DsLp
         7OisUxfCoHOBeOx/xeiw2UDLqrizsNhIojI7DKMWC8K8O4AYYW77Sby46YQb4G1XFYsF
         d5JSWRgvKOiiBrUL5HIF/nBULPDSI/n0o5Z+ZCZhMuAzMa60jjmRvfjTemc/8++JbnDe
         HAWPIh+1yN41yDBujpJfl05U9ha/lDtdMmYaor6y747GsTBM4jeC3FsW28GfpmYyWqGR
         ZckA==
X-Forwarded-Encrypted: i=1; AL+hErHS6VGvi1SeHynXFWZn8rhA6nF4BT1eofO3vG4KwDNDgSCkSGolSKGujJd5rb1WcnGaaeDL3Wxxeg==@kvack.org
X-Gm-Message-State: APuU4Z87X2KAmpSCkz7GJc3u+LzdxItoghpFfcm3Z+7WfhAiMXk6DhDu
	TtcHq79xDkYvpiz6EVERQcnidaSXIrKLCViHrs3f56AkgRmm7vgRXb1o
X-Gm-Gg: AZFdTZdAgDkPNGSQPdLSr+HZfgWF1uRiIK7SLpDSFHztHlgHM9GGx1Jlpyqc2MtpyNl
	l6tpj5+b/t6lqrWHdV8SHSdvtUgxi4JvgpNw6TGC4QoPk8DnpRjXGq9BYYmFKvkwF1QUqy7PO1u
	S7YLOKzxNzH3RSstmHYOm2VfYoGd86SUrgLsOVffaQ/4mQoMdUFUexiMOEvNW/zvFBkUZ7/w050
	6wgrjSIZfnvKhDq3YLvaZP4aOsDsOS1lmMjbzlxGpZH5Gzciy9LXQzHnfm5bEfRofHqNV4SPtYG
	Aw0jxFCE8bPBUmt+7Gayh7zkM52nBc1kzyOgaB7iRjHuj1+N39aV423MmAzRzJoTWpDZmoUMs9B
	AAslLwzd4jsF4DkdOJZCF2e4d5Q5XNCgYQeBRBYmAuI7Q8WFNNCgpOM+ho4KjTo7CqzIKLKxHGl
	ofmQElhSc1T7ZVLQs8oSad8w/zRXy9OQijwjizV+7smbhSeQfonnm8UJcir+nYOvB0NN2TTNBdC
	nXWp19zgyHC/e+MCISaM4V+F6Agen3G7cEsK2FG9j/IQLRm+STrZ1UoDHZr6rt++wAa2S8U280m
	aLRRFMOWxulp1MC0WhohxQdMXE/1+V2a2JREn+4F5LqUkXdVKGCctRJ+AxIcbGJQ2TjSS5YsT4P
	KWSrMYGL/RP3SXoXvDPCh3F4ErQvgOjRFBMl71Q==
X-Received: by 2002:a05:620a:450e:b0:947:b201:fadb with SMTP id af79cd13be357-949ba9b7434mr7642657885a.29.1796170728148;
        Tue, 01 Dec 2026 16:18:48 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3f2de5sm2928490085a.29.2026.12.01.16.18.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 16:18:47 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
	Gregory Price <gourry@gourry.net>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v2] tmpfs: escape the space in the mpol mount option
Date: Tue,  1 Dec 2026 16:18:43 -0800
Message-Id: <20261202001843.71256-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: rofq698fz6y4pi7unbyf3f3chtnt4atd
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 22B141C0011
X-HE-Tag: 1796170728-925562
X-HE-Meta: U2FsdGVkX1/Vr2G/5UkOrw5C4vBw2gJ1TtudHk/mG3dRvn7v36ZWD9mpDF+x1toJckBP7Bx82x0qYg1UYxzYWMkp2JHuljVSpkC7HGNb9+WzUO4ljlc6w8A5yXJJj+QJvJO7hxyWLWmYfmejFgRs9iNd+OTDaDwBojl2g2XfWD/4p4w0Oze19M7LWNyc8MWd8XVrDmmInxTdYPw3lrxGmgt+5pA+aFr7UYUZLiYAkp4Qqn4K0vaPbJTIJZHnEC7kVr0GiTnvR/QgB1iPvKBS2tTpEspSy4wek5zRnuDS5dLx7XPa9Dw5m50DJC7JT6rEszQX5ADcamwDRvob37yXM2US1Okx0g48vy8gRTjPg/orEydgvE6xpQxQPjSvFif2QEPhYSfOBXc5VFPM2aPKOnih8m/9JaE/asMjNqXljboZI8NIMYslPM8w8avq0nyl4tSiXavU/LiwKyciYbxq1mk7PGBd+fdgJKmSqo/IdFbBu0g/JZSNJoDq5S/IRYsQXNAE5MbIVn2XX/ZEP6r8RU/UYZ2+4S9/nXjeF+mvwn/XcImiJUGrRd0Cn0QEQrwKXC9ibTXVFlTNlIxrQqkx65aa0XkgB3T4w+HCSJ/TYt3PNwcx7G0mVaHlUX19n0qg4WeYpd+/dOowL7qt48q0+523iUlX/hKG7FP06/cPnQe2Wu1yaqX5zVrz+/Eg83gy4Ad+wFYgMhMBEF+nctpNcZJDWTWjOLY09WwBN0abXhIzOMnIvxSmD7F0SgsT5k+24H1dgyydTCUyGJ26AYCCdnNPH8p2TuwgfuFT1cVYJXLXYbOR6KhvJtOkGEl8Q3x+cnUitN+WR7KwlZcOmdAKfBbDW73bTIIYo4TyuHjTP8vNONrIOXhT0SrS4JxsteQVSQyCJOkmAZ+R7zGkmrxPPhgbB4wOuWZDediw5sg//YuRySPg7JL/wBJgE2ZCTU2Mumc60B8wf90OW3WnnjX
 A50tqR5/
 lDxzdf9CVuY1bM7B8+ZyiprwPMTMHHddIoVWibc1cD8zrt+g8ub4FQ9uHrHxUx23VA3G2gZrG/ctkJ2/iEBeMiwa3Ib6NBYNyvEQuTHwuuRzHbaz/EpDv0DUyE/xAU1/CddO91xEBmaQDKLNRbz4AsDFdbjQjfMoSCQycLT8gvQEYWL2sWDZUKUefSfDRk0Y+JuEMx3F+Ml3syl4v4GzYOATF7ngALitihjCucmv7lI1DJ/Mlk/TLlJmkV861bdA2V3gyxD66EchQoj9EnbcyyF8KtkUgZcsZQbWlrQdeV6ZeUPOA78peBTi6yp9A8Qy3B3scQVE0w9T+ZyldVRU4AW3U5PTdmXYjOz038uoidLNYHUA4TXYxsCfdAABQ7KzdgBIwwxgoNiLBvEs2qfRBhaJMIDAgeG39lT242oqCWslecJ6qxaHFAIpb4amCZhyRT+ZivQ7Hyu1cO4ZxeMTwvbRIeeQ/ne4g+JlQ0JixBKJdPApN5SuRwBy6NYXSLbvUvYiuIUCZtZq+F+YRYbL4YEQB6429aRzY3OZfVEs8akMKJVX/4lB4rfyHsdYgKQSMLrqVQfG2qYVqtbHOd89wtkr4lj9txg8PGoZrtnMbnH7oFN6oecaCQEV0KOeuV+AOI8y8+tUEqA9YLmv1lusV7jt2QA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The policy names "weighted interleave" and "prefer (many)" contain a
space, and shmem_show_mpol() prints the name as it is.  Readers of
/proc/mounts take the space as the end of the options field, so
mount(8) reads back mpol=prefer and an unrelated remount replaces the
policy:

  # mount -t tmpfs -o 'mpol=prefer (many):0-1' none /mnt
  # grep /mnt /proc/mounts
  none /mnt tmpfs rw,relatime,inode64,mpol=prefer (many):0-1 0 0
  # mount -o remount,size=128M /mnt
  # grep /mnt /proc/mounts
  none /mnt tmpfs rw,relatime,size=131072k,inode64,mpol=local 0 0

With "weighted interleave" the same remount fails with EINVAL.

Escape the value like the other fields of the line, so that the space
is printed as \040.  The mount above is then shown as

  none /mnt tmpfs rw,relatime,inode64,mpol=prefer\040(many):0-1 0 0

and keeps its policy over the remount.

Fixes: b27abaccf8e8 ("mm/mempolicy: add MPOL_PREFERRED_MANY for multiple preferred nodes")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
v2: the changelog shows the /proc/mounts lines before and with the patch, as asked by Andrew Morton. No code change.
v1: https://lore.kernel.org/r/20261128233747.60722-1-evanfengff@gmail.com

Tested in a 2-node NUMA QEMU guest with util-linux 2.33.1: findmnt and getmntent() show the whole policy, both remounts keep it, and the options read from /proc/mounts mount again to an identical line.
Found and written with the help of an AI coding assistant.

 mm/shmem.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index a5713109c843..75f0223084a7 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2045,7 +2045,8 @@ static void shmem_show_mpol(struct seq_file *seq, struct mempolicy *mpol)
 
 	mpol_to_str(buffer, sizeof(buffer), mpol);
 
-	seq_printf(seq, ",mpol=%s", buffer);
+	seq_puts(seq, ",mpol=");
+	seq_escape(seq, buffer, " \t\n\\");
 }
 
 static struct mempolicy *shmem_get_sbmpol(struct shmem_sb_info *sbinfo)

base-commit: 822ba3a89c7896b26e4beb70e2ebffb881924dfe
-- 
2.39.3 (Apple Git-146)


