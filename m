Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C384F606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1d4V7lIn
Received: by kanga.kvack.org (Postfix)
	id B03426B05B2; Thu,  3 Dec 2026 17:05:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AB3346B05CF; Thu,  3 Dec 2026 17:05:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C91D6B05D0; Thu,  3 Dec 2026 17:05:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 776776B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:05:33 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0480B1201A8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:05:32 +0000 (UTC)
X-FDA: 85504054146.29.37B251F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 4183720007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:05:31 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=1d4V7lIn;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796335531;
	b=tyovsJmjlzW5uvFQjxFhuz5TMQGYI8we7SzSBXrUHyXGUpFdTZDtRGAkw6F1DUchRE7ldz
	F6pE5K5kWoS/qhX2SgAS2QIR/PvvMtimsMwfgeeD9qFKrewQR+HZe+3VGi7xlqiTSAN9L0
	5pDn62JnsxFrBZiIX9qGSXtKChj1kgo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796335531;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=e2Ce4FbGS7l+QuPKDtNXrRldCfwyyuplTLoUwps+9hc=;
	b=4kjUl/6uAu4SqKGP5257uw2Nk3ELFmYu4bDSOhmPplzejcKqtgwd4HlUbGANEPqgcViKyE
	RKVU/Yer3sSaottUCDeC9TD/DGwQ7aJL50i5upWPiaQqVOxoAdrti5HvV36BXKYzYN4lKW
	gG+kyWWTNx/mVQhjmSFzhHEyrJEQxsk=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=1d4V7lIn;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8480A435C9;
	Thu,  3 Dec 2026 22:05:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A81B1F000C2;
	Thu,  3 Dec 2026 22:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796335530;
	bh=e2Ce4FbGS7l+QuPKDtNXrRldCfwyyuplTLoUwps+9hc=;
	h=Date:From:To:Cc:Subject;
	b=1d4V7lInN5n4elEFfpBT+4AhQUKfwIlCKygF2mZ0Dsv8KHSRwnR0cPI5fU6ERe/8Z
	 SmHhRrNW/jXxRJPGG8ecXhQPl5SAsMgB6SxIaY9iAH1zOsaeijOut6o1QNEZkRUHCg
	 5sW8jglhrva+5Jio+9Pm2sMCyS4YzBAUoyqt6mE8=
Date: Thu, 3 Dec 2026 14:05:29 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-mm@kvack.org, mm-commits@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [GIT PULL] Non-MM hotfixes for 74-rc5
Message-Id: <20261203140529.b8e4969ca2250a3dbce3f49f@linux-foundation.org>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: dpqywr6zqbad4smes7mirukok93hbfo4
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 4183720007
X-Rspamd-Server: rspam07
X-HE-Tag: 1796335531-994619
X-HE-Meta: U2FsdGVkX1/wCDeTC27PQ4iRF6bCqvOwRRT56B4/v/82arGaSsfYiFFnnaKhq0QyPLaYlHD+iG/g+BMIQTdLEEGIjYNsmURlZlhP1+eyPBtPeZi8rfqwRNdO2FAcNaL4SqeoH+UTwBePw7uTPNsKxwzsHNuwaUBsZmiAGQm18avRzK9WoWCmErm+ARIQhaVd4foYZo0tT/WBxqLyYGClWaO2j/Xd80gqGYmfxbamHmjrkS5Bbl+r8oT2VuUWImrvGYh+QQzk6GhSb44LmqDGheEjKWlHoEahwn3LldoKbatYk3jAeYgAlE3Ac4bY04zW/g7BCk4LqgJmG7MX4uLKzP2tYM2/69AcCNlwXd233rDSRWbuEfsJ63REaLCvzmleiAE0uDpymixl6ju2tC/NDKARW39bHLvjVUOKw/Hi80kfVx78XNK3M55Py+OPeKNLbiNWwyNUQS9eIR2KI0D9l50CwRoxInfutCIMKbkAtqOT+wHMcfAO4c5r2+vUOnaIdzPCOJZkU9FmyxbXkgMn2pp6PBLEYgYiwt8Ze75EwYvR88k2x2VGzxNgqKFuNkn/kqyEhrzGK+pa56P69NFinfnyNhwYL4ZG3gtldpmLschlZXc3TiElYh+mXU1iPLqT8WAJce9CnGOn6nAAz2iQPcA66u1Sy7wWCDiFiAly1EEovnD9o62BbBOXiDr8qFsVoFYDb+tt1ryRhq2GEPAmCPaw6pvc322418li9Upi4KbVYEiIw9wRyFqCXhCcgPOKk7A0G/yDBPDX7q/KiJ2zk5oM+s63bZ7YXsW+Z6OBepGVI3+2OUpX1LxTpSZ3zaQn56OeuAWfRtW755xBNYRzT8YUTlMSyDRd533kYsw7PzjPkh1ZIjadq/0XTPeBALOP/X0LEYDRYZH1P2Qi1VonNVj4wQzNujO3/qY4rLqC3/Omp33hRGcVNopX3fgMG1H9SbHoinfy2RuO6Me4zoa
 X+qrHTbA
 +F13i3wnBhCy00bGz/o36XZh60Z6LrtPw9UZP9slPa0LPm8Ad+NfbezhCdKDLwNKE1eH0l/G0eE8J5MIN5mfIlRFquBeFgBDJ8nsB1FAUuArbXEt3YKiSf3rs5oAaxAqCNRLSmMlglj5cS9gjoq26p6xOj74lA+3t2yvJ0NIAy74LQnKKzHwmTcmZwdABp6D9u3vtt4nNcDwuYVzzP6hKDl0gbd8MfMS75+RVKt9/sii0uN0d7J32ZxmKV0MW9uqZlUdG37dbjvQUoBDtW7L/V8X7slCE3nWz5HXuAIVUWIX8pEMfU45M++8yevMAceeBwcYCy8QYVJMta97bkk21SMEoWK0z8ONyebt6iPwfVu+g/md4RShNSnzW4Z9kXOVgB5IQVT1GcthnQwl9QuNL8/f7zqQ4qjrCDgZCdQ8gnvOLSDWj888iywvnT7w9DtIuCU24jc8XGRbDFRQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Linus, please merge this batch of other-than-MM hotfixes, thanks.


mm.git review status for linus..mm-nonmm-hotfixes-stable

Everything:

Total patches:       11
Fixes: tags:         2
cc:stable patches:   4
Reviews/patch:       0.45
Reviewed rate:       36%



The following changes since commit 6cce17ffe54a9fdcadbadfd59c00de7ac2cba25d:

  Merge tag 'staging-7.4-rc5' of git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/staging (2026-11-27 11:36:48 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm tags/mm-nonmm-hotfixes-stable-2026-12-03-14-02

for you to fetch changes up to d9472b052944503f2d43787ffdf52fc822b98c5e:

  .mailmap: add aliases for my many identities over the ages (2026-12-01 19:50:15 -0800)

----------------------------------------------------------------
mm.git review status for linus..mm-nonmm-hotfixes-stable

Everything:

Total patches:       11
Fixes: tags:         2
cc:stable patches:   4
Reviews/patch:       0.45
Reviewed rate:       36%

Summary of patch series in this merge:

- "ipc/msg: prevent reads after queue permission revocation"
  (Hyunho Song):

  Prevent a blocked receiver from taking a message sent after IPC_SET
  revoked its read access. Make it recheck permissions before receiving,
  including when IPC_SET races with its insertion on the wait list.

Summary of the 9 singletons in this merge:

An OCFS2 quota-file extension failure no longer tries to free a NULL
chunk, which could oops instead of returning the error. Allocate the
chunk before extending the file, so allocation failure also leaves
the file alone.

Unregister the JBD2 shrinker before OCFS2 journal shutdown takes its
semaphore. This removes a lockdep warning during unmount; the reported
cycle did not establish an actual deadlock.

----------------------------------------------------------------
Andrew Morton (1):
      ocfs2: unregister the JBD2 shrinker before journal shutdown

Atanas Filipov (1):
      mailmap: add entries for Atanas Filipov

Hyunho Song (2):
      ipc/msg: keep expelled receivers from taking new messages
      ipc/msg: serialize receive permission checks with IPC_SET

Lyude Paul (2):
      .mailmap: fix alphabetic sorting of Lance Yang
      .mailmap: add aliases for my many identities over the ages

Mukesh Kumar Savaliya (1):
      .mailmap: update email address for Mukesh Savaliya

Tushar Nimkar (1):
      .mailmap: update email address for Tushar Nimkar

Vivian Wang (1):
      mailmap: update Vivian Wang's email address

Yuanfang Zhang (1):
      mailmap: add entry for Yuanfang Zhang

Zijie Zhao (1):
      ocfs2: don't free a NULL chunk in ocfs2_local_quota_add_chunk()

 .mailmap               | 18 ++++++++++++++++--
 fs/jbd2/journal.c      | 17 +++++++++++++----
 fs/ocfs2/journal.c     |  1 +
 fs/ocfs2/quota_local.c | 13 +++++++------
 include/linux/jbd2.h   |  1 +
 ipc/msg.c              | 14 +++++++++-----
 6 files changed, 47 insertions(+), 17 deletions(-)


