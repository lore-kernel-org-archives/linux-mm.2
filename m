Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF92A606A324
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A56ZViaS
Received: by kanga.kvack.org (Postfix)
	id ACCEC6B05B0; Sat, 28 Nov 2026 18:38:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA4116B05B1; Sat, 28 Nov 2026 18:38:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9BA246B05B2; Sat, 28 Nov 2026 18:38:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 692146B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:38:06 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DA1BC1C4117
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:38:05 +0000 (UTC)
X-FDA: 85486143330.20.CBABA41
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	by imf06.hostedemail.com (Postfix) with ESMTP id 26F93180009
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:38:04 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=A56ZViaS;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of evanfengff@gmail.com designates 74.125.82.181 as permitted sender) smtp.mailfrom=evanfengff@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795909084;
	b=YzLYTNOG7UJ7EfL8Xh3lmJTCzXytMT5qsWF/lI9PX6NR5Hf5uchAgzk7Xntrd2lSp8UIc5
	/Le9A8WZLwIZ5pzpfMYqcYPAhsY0pRJb8YpFXB7Clxj/BB1oJtOe4Phl412BxpzV+R0zBB
	5914PrEaX9jvM12CDXD4N30l+coB+UA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795909084;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=hOW9K62RPRQbx+GiHqAMC1DD7erJnc+ksjsTibH5Vmk=;
	b=hJG8In/4ETFYBbYgUS7h+u/A7cWWn7I37tG1xZ30i+zu+Ak7ovD5wwu+60rtmuCXAD4Nx6
	2BlFmFdZt1E4gVsnJYv0ATaGVwMcUxITO+2H8v/HYaZ1kk0jYTdZ6QSuRghh2+78ycFIS4
	DT4Jec8qKLsdmForYynymIxVfwagVas=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=A56ZViaS;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of evanfengff@gmail.com designates 74.125.82.181 as permitted sender) smtp.mailfrom=evanfengff@gmail.com
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38692f62b22so13189078eec.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 15:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795909083; x=1796513883; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hOW9K62RPRQbx+GiHqAMC1DD7erJnc+ksjsTibH5Vmk=;
        b=A56ZViaS/bRgLX9yIawib39EOhijrCPpMAxab7fFsXKYQ/0atwOba1FH70fe9iGM/J
         P6ufrws5YDCPKBZpcM3JztpBa5AaJ5p5UgFoG/YBQWzuXLv0AKRLS3wU/zT6f9rEp8EJ
         sgpXijXyEKiskJHKm6k+6fnnzICa2Wyhaj5yAN5uwuQztJyJY8MacuX0vBixnRgmJvHw
         Y5Yo/vzsIleKBKu0VRKvgDrcbXa6hQr5OoN3D2QubGpi8nhKtdtEWUPvPrJbFrWPPxD/
         adDMqtRx0ldd3N0Kj7dM0ZOxIYNDj7v8q0whIIRsUYerHjbXujmi+yZl/HbQHjy4FTRM
         n+dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909083; x=1796513883;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hOW9K62RPRQbx+GiHqAMC1DD7erJnc+ksjsTibH5Vmk=;
        b=uS5DriI2+IQ90Bc8dGVg0JCDBUUh9vvKDyce1RJyVf30S5xa+u9h4fs970UbLspIul
         6xXTMJvEJATb2Af4w8YrsCFCCtB7Uo6Vv0EYE4dej4iyunmfgqZF4mF2u/7esaYzRwGj
         wBXGIWoBTOwFUfADe3ZpTxUyoGByU/A0qC9sVlUcCNi4pjUfVcjg46Qogl0WWl4+IONc
         ycRZOHz0zdYYazVbLbCGJjLi4YZnusw3fU6NcWW7PLOTaE/tgDxXw5iyg6gGmkuE3PpQ
         39SjEX09/CLhXnH4fF/jNkI/5DSZLWHHUQ3XkjJKcU2L7nM3sXG9QAkVPLSDy2BcLFB6
         u6qw==
X-Forwarded-Encrypted: i=1; AL+hErH3gGW5alL/6kvMY50YwO0k8IReLSK/HHOjGXYo4m8x5LV/wRYrOJgBDaezjHSGqHOoUCTbhg8/6A==@kvack.org
X-Gm-Message-State: APuU4Z9u302IJaHUJ0pAzt4Kl1ayaE0PQ/uNGGG3+yWbw4bYP0Tcd31I
	mjNSZb2EOzr5VBYOkMGnCMSEs6mvM8YkHgQxCHj6xDELGk0bYIcx4P3/
X-Gm-Gg: AZFdTZcgW/ns5VaWZ6SRLURY9P8sHNT8aDCYFBzcl7u1yYbzAPspLrpB4fADJLpuctw
	bMF0oo6om0WHuCMRXAv7UZiOfy3tOvaTa63+R7zw+Hrx3e/vEpS/rvsXsK5b4K22h0ns1LW/hJ1
	evZNxmEcezkvL1dZSa/QIr4iiixo0Q95qbYAgB7GAUfYiNU8Xc1y7ynwpg1bUdYrCC+vVLdE1wK
	qPsSnhWz1gbOKuBpw2/cb0ehiI2QFwu/u6hr3m9muoSBfB7gnRdWWP6BcoDZIU2USd9jr/87lde
	lN31mtktBrvmJG+xdP1Aws8DitGtYC47vZPZYplP6+o+Om/wnVQOdOisaegcHLRNoSGrrlUj44W
	lMJphCcoZJmK/G9UNQS3VB0AO6yLaqcTrgZuJk+zwtGGYVF1ABugBX1NnrxWq48iFlqTkzyt9Aq
	vQCZOiOlC8hv5QXNdJCc6LhgJVlbVuqTbGzMJIXh04xkOCvR3UcS27IsWIo/x0OW68O6yemFeg6
	qaUfGn3xPzcgL9WrA2Svq5YzfZyljNzr3TjvmxKZvhvmGB4hL0iKOqc3RoXbsv8/FJWKqQlAi5a
	ExcIxIKmg+6SlkaWvQdSZWsuKRYFedXsIEOf3TDZLlt58VGGV2jtJpXSf3jX7Wyi7KSd8duDkQa
	fcmW0/xCs4iLImzAHAErg5egWzK0iXA==
X-Received: by 2002:a05:7300:c8cc:b0:386:6116:c389 with SMTP id 5a478bee46e88-3866116c625mr23775281eec.15.1795909082707;
        Sat, 28 Nov 2026 15:38:02 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm148581220eec.3.2026.11.28.15.37.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 15:38:02 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
	Gregory Price <gourry@gourry.net>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] tmpfs: escape the space in the mpol mount option
Date: Sat, 28 Nov 2026 15:37:47 -0800
Message-Id: <20261128233747.60722-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: ifbkjtc9wwnrxujwbjocshpm8p7q3kpu
X-Rspamd-Queue-Id: 26F93180009
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795909083-793768
X-HE-Meta: U2FsdGVkX19E7SlneOi26mLcQRiLhBg6dvkosfyAdVdaa5VTU3sg9NoGd2EPNZy1chGt0TP87TBx6E5opmftzdT9lKQ8Mhycdo4pKRUthS829Fo5oDC3b70kiVQLc5HMimX3NA9MGkXfw6YPl01lQ9PCm2b3YyOw0NOwQXF3C0t7Y6Qvb9fbg1CLFPEjMjKWZrBNz5PmtNqJwB1b0tUnCzwe+GhO5mO1Nzf1xgFcTvwttuxLho/ZToMuc41+o9vW05xruRkS3B3PZ3DVHrOlKu1WQ2Klmny2xtVs+J78rN835YIQhgKVxsCR1/VumDCgjnTOjPV4N0CC+pVUaUuzlwivQIGJiuXCZDtoXyYfzffHuGUcXL+gKRMWZGBIiD5M+ByX81b2Sdib3Dmq7D3RleVKU9s4pSJoBv3Z0QYOFjnfkO0YKGn56tMd3iaMhCOaP3wspSR1ihjWCihkFiqFV1WisfMpFT6AHhCIKsKSaciK+8TNzndV+xTTKJE7ydiaRZ7jKK/COrwPejxH3DOEwyZSxIE+9JaM45tL9SMgWpq/VwgspnZEK3koLADvEjYQZXBHRoyhoNV2XVK8BwK6T6iIjvy8MH2rZEsAigYLk19tvCFDeYJFRHay6cgFrX3bNyxu6TIW2ZQcnp2pQnjzscZFI6Umoftdg0yw7+Yb+JSQDlYSZL5kNmck/2QUzpNMJ56pUvpYS+QudFHKUcHQLk1/G4/YkMkUSFxnaLgMXAcJeY9B4lhGG/g4/dt1G8R/0x+BzK1r9FE5zcUOYsLVNpv6YNXZQh64cVN8iPClp516W0ecrpymssj/pLV9IA0qkP2JoowasvEWW+IbGLytvdXfLi4/7wJ10qeCeI69NjeJAFYTAN++1l1KYwN2lU0EHs8P9fjptl+z+ETuK/ePu8rHIizJjsgy1vfnC0hshK+dnYT9ofm4bS8z7uPyl8FhL18qMnP2J0JQDpvMCSU
 M9VO5OGw
 UB/ixdoqkqF2TUTrMTIC90ABnWawaOfC2bD8S5wkV+ryuXDOCL9blVwmJM0FRt/Dn6IGe5O4vEOioZhe6CdRXRWR11qxrmeyaTvUxgCHBlHb600xdoHsqvHtfmAiNdD8iS5uAXDCFl4fRY+BVOxfrx8JTUttlN2MhVjl0TCfZwbc39N4k/s+7v+z05dKS3Vox6Fknrazhr/Gkkpx+P0ZPbSZtjjCQxWS7RxD/+8GExAkZZwIIOpSMa3+8QRg/dhQVuSMybGZ0bulz873N7Q3cRefhOa+vu3Zsnhv+QuGSsU/wyymAKJ4Y4CoNKAi66fPPm7Eu4jRVMim+MfGi6gnCxK0xOBeBR45pSbD/wbol01sxoOvoJP4Lgq1suXmm9OPNhFAZNbXrtZ59kG/7ceKHro/gmQg97dgX0xbCSjVNkPkZveEIG/yoYEUv1K1aVLaDUk0C52HWxxUu9Ywrp0sIO9vmP25DrCYhq4Hko77E7tnNzr6vNkEOWfpDht8/Q2g+SZwKCMvwOWgBQOYBpZXaQrb85R8UVt9d0UmvInECN/Z6LaebREyM0ZEA94oGz1WtdjIm7z/OI5Rv35d3Mx+toFxLJYQeGVNRvmIIOdM81tU9bFlZAuWPh5sIYg==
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
  # mount -o remount,size=128M /mnt
  # grep /mnt /proc/mounts
  none /mnt tmpfs rw,relatime,size=131072k,inode64,mpol=local 0 0

With "weighted interleave" the same remount fails with EINVAL.

Escape the value like the other fields of the line, so that the space
is printed as \040.

Fixes: b27abaccf8e8 ("mm/mempolicy: add MPOL_PREFERRED_MANY for multiple preferred nodes")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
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


