Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01B56606A691
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 12:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Nxcw9n/C
Received: by kanga.kvack.org (Postfix)
	id 1457D6B05D5; Wed,  2 Dec 2026 07:38:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F58C6B05F4; Wed,  2 Dec 2026 07:38:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00BD56B062D; Wed,  2 Dec 2026 07:38:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8FA8D6B05D5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:38:54 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 28D9B1202B1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:38:54 +0000 (UTC)
X-FDA: 85498997388.27.08A6596
Received: from mta0.migadu.com (out-77.mta0.migadu.com [91.218.175.77])
	by imf01.hostedemail.com (Postfix) with ESMTP id 1493E40007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:38:51 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="Nxcw9n/C";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of cui.tao@linux.dev designates 91.218.175.77 as permitted sender) smtp.mailfrom=cui.tao@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796215132;
	b=qa3kqaFTl8H/mMlMOtyA1ZGcgfgAIntLfsnHKZJM1hyv4Hba/7UvdxPZlm5pY47fZTkOc2
	pXLR5wMVECLK5JZD49WzyEawRPGhNlvn3vA3GqRUVO2GyuwAIhCEtBoxwkhuX5YuusTlgV
	fhoIe67uRY/Kp1RpnSBa7+m4WGGysWM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796215132;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3+egCpzg7k8NzogBePlJVkispCuOIsrRxb74e6FNBdI=;
	b=ylPUjZowH82NITtwCzcKBvbyBzX5oUiuGWsDqkEPe24wwkZHxqNIieToguacFxkfVENqv/
	S6s5m9apWRnbFiwBTrVgq+I3PoymCKSlNlHtrHgMEidJmH3EeWCO761d0U8dArh5HMQVsH
	BQeCInZWO80hFBDomQYHgEneVd0O9II=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="Nxcw9n/C";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of cui.tao@linux.dev designates 91.218.175.77 as permitted sender) smtp.mailfrom=cui.tao@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=/l/JWtM8MdybAAvfq7KaB2mnZyCGmRI7+4qyUDaeVrs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796215130; v=1; x=1796819930;
 b=Nxcw9n/CgDTDdsQq+/hSq8cQSVo8iRWB92wVTi2jZ8kbyKA4Q2MUoysDIkxI8a89DVIdJtbG
 DyuL3DPaBM8gubv7Ir2Xyv2efYoN9M0+Y2kPI8hV5Az35XHYPLDwBO16Fg5H8J5Bl3esHRy0nbJ
 ZpES6HM+Cdo/huNwME8u6BvM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 6d59283daeede9c5;
	Wed, 02 Dec 2026 12:38:50 +0000
X-Mizu-Trace-ID: 6d59283daeede9c5
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: brauner@kernel.org
Cc: hughd@google.com,
	david@kernel.org,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	baolin.wang@linux.alibaba.com,
	andrealmeid@igalia.com,
	krisman@suse.de,
	linux-fsdevel@vger.kernel.org,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>
Subject: [PATCH v2 1/2] shmem: do not inherit FS_CASEFOLD_FL onto non-directories
Date: Wed,  2 Dec 2026 20:38:33 +0800
Message-ID: <20261202123834.2439906-2-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202123834.2439906-1-cui.tao@linux.dev>
References: <20261202123834.2439906-1-cui.tao@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 1493E40007
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: n67b1jug4yhnwc88tiu1qc1p19kwcgjf
X-HE-Tag: 1796215131-727157
X-HE-Meta: U2FsdGVkX19pNbhoLjMAVV5uEbNmyUUFcw/3EZ5MTSVpQ9CNEJ50HLRR1iif8KgjdsamqwVyvnF7QJ0iLd2RKQcocemIpwB4bRMk+c0fHVH0b87X5ouIkv9bPJaSy43NmOgHAX3RjcA/k/4Wa/9gaEE0y2W77CY/AewUqLVYRwLRAmcXiYpj8zfVsQ++Jyqp4vucUP0aXOEwCbcXxp7Trj/Cz39cWphBVmaAUP6VxiCoyIv9R5iycjzOkbfXGYRAyJ4SkL/HDYHPauRot9PDRMtRK3qq44LEl+xwjiJInRTe77+3NmcSJeOC/0hEJ6uUZykcOvHe+d09ch7q54Dn93cpbkd+T8gI8osq/LQ31x+LwuAZYEhmSOf9kGH3g5Jz3buW2Hnw9vvCTwTHxw2hD1TTyz9F2MsyQFK4ap0B2OTZSSaFAozMEoW66xeYVtPgEdd0EwmfRGy9nlAIaWF9a5i0x0lrznngEnJjlTf9nLmaGbMKFS7N09iCdXmAlQmKvBJNl8uoQphXWrFIyTtZ1ve7zz7XBL/UnAzp16UNFPZYS6902ndHF/imX67b0u3XSIWnRXMTr9KUqYo2BJqdFtjZ03X3yISARda4OlxHslYswkrTH4Tr/IMW/NUFRAnOp1XPRN4jHaCwhfyr9I7vtzkdnNXlVEnhoDBQNedLWprZtn1/kp09ytZoOIgHAw7BiDW6eLfjQYVz49dmlYPccA5uznBiC9aO7tdo6tI4qoNGfsg8rtJL0ZJj6c1sWLf5Q7sOJzBC7GErXNRNaJPYrwJrdJFUGomCWvS9TCIjlLDIeAVjKabej3aDFDEi1kECekNCBP0F+3o/SEuv9+OOBtyFAz8cpeIwMpsltTUIbX/VKR5txV9rtQH3xKsVyzcGkVbQFbI11wHwGBD6rbwy+l3Jx2I0XRfrMVn0GbLP25AlCtgO0BxU9LXhT/QPh0BYm+mB+yvwBN8/RYp/KJM
 hJVergxG
 HzFW54tyAQ/wLlQh05c4nsWLrIOuubcqeCmFHHnRoHvKIF/TxHxha+C421/GKBvcs+U0I4Z9JeBadcHfz3K1GTiAfsHc95u2GG+kUuidSOkVQxMdXK5ntzsJCTv5df4zm/I6XiRtfqKQuV4r43zW96VZaJpmemaw7NON5o8/c93ARH7HKqeUqLT/fjj6V312B5bSu+UYsIhcOToCNV4ZDU/KodaMG7RSkqrxFSw8m5OwOFjbD8M16RKlKcDEO7Mu9JEhCWNK1vRshlL+6Ugo5fikCfuIAgtBGPbWz0fW9W7dOEYPNd4AnKPwZZJu20aE4br++PiMX5hmQqOgZlfDRS0jOhhXBsDuP9h+lA5ld/DmQjdh1V2LfaYdSJfTB9jzly3BiixlMqrYMEdOFvKYtUo5C6PGHc6bjjFI8WRRs8pNwi5aub+/SriP0pDJcGGilOhEcDDTfJ2oQViHcp49mgB0zLrF2y+6MPuC3ncIHUa+9cAVR2s29buaH+gPEwtxNDuCMpSp4grFNGM1dPkVxwrgPj+IeBk/LAJUKSxtznaK0c8whijrkj0P7h7Ztfl4t9SVEwiwKL0hrZfk/Lasah7aBGI8K1gsIgRWI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tao Cui <cuitao@kylinos.cn>

__shmem_get_inode() copies the parent's SHMEM_FL_INHERITED flags,
which include FS_CASEFOLD_FL, onto every new inode and ignores the
-ENOTDIR that shmem_set_inode_flags() returns for non-directories.
A regular file created in a casefold directory therefore reports a
phantom F flag via FS_IOC_GETFLAGS, and chattr, which writes the
full reported set back, then fails with ENOTDIR on every flag
change while dropping NOATIME/NODUMP from the same request.

ext4 and f2fs mask inherited flags by file type; mask
FS_CASEFOLD_FL for non-directory inodes here too.

Fixes: 5cd9aecbc72c ("tmpfs: Add flag FS_CASEFOLD_FL support for tmpfs dirs")
Reviewed-by: Gabriel Krisman Bertazi <krisman@suse.de>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: André Almeida <andrealmeid@igalia.com>
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
 mm/shmem.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/shmem.c b/mm/shmem.c
index a79e9b82d1f5..a674162fcd3b 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -3352,6 +3352,9 @@ static struct inode *__shmem_get_inode(const struct mnt_idmap *idmap,
 	info->i_crtime = inode_get_mtime(inode);
 	info->fsflags = (dir == NULL) ? 0 :
 		SHMEM_I(dir)->fsflags & SHMEM_FL_INHERITED;
+	/* Only directories inherit the casefold flag. */
+	if (!S_ISDIR(mode))
+		info->fsflags &= ~FS_CASEFOLD_FL;
 	if (info->fsflags)
 		shmem_set_inode_flags(inode, info->fsflags, NULL);
 	INIT_LIST_HEAD(&info->shrinklist);
-- 
2.43.0


