Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D99A606C6A8
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PV9t0LGV
Received: by kanga.kvack.org (Postfix)
	id 28DFA6B0691; Fri, 18 Dec 2026 14:23:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 265B26B0692; Fri, 18 Dec 2026 14:23:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 154B76B0693; Fri, 18 Dec 2026 14:23:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DAE216B0691
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:23:52 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 51D621207D3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:52 +0000 (UTC)
X-FDA: 85558078704.12.C349C3E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 7ADB8A0010
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:50 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PV9t0LGV;
	spf=pass (imf25.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621830;
	b=DPzyFGwhsNPHuq5i33IlFjah6ds1sCaVxWBq3e9mHzyqAr9uCa99WDiJ/arN3BUZtme+gl
	wiRv65zwCtsBfhk8oW5MWxv0zJfEtndaJz/z0kuuJtPhHiufZsRHWdjtSrQ+poplvA/8GD
	zKweDMlBx3251884xoHKDruDobEdYOE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621830;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DY4PJFKhI2rYVT1qzfZMMDRwKVPKiMm0tV7m4i5FiVE=;
	b=Nn6HZHAC8i7aBNVTU5s67ruhmjD3kipko/NNA6N8KlhJuT32mcU3qKwj+klAe9+r6qMyV/
	EeRyZkjfCKAHEnbPsOazkQiOd3xWKyuhpNTONa8xYVF7qeHCmwClCyYiRrjFyQwGNPDgGw
	nkfJW8QCeY+9A+maTnZmKF17iBTcjBI=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PV9t0LGV;
	spf=pass (imf25.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CEE334607B;
	Fri, 18 Dec 2026 19:23:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 876601F000D9;
	Fri, 18 Dec 2026 19:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621829;
	bh=DY4PJFKhI2rYVT1qzfZMMDRwKVPKiMm0tV7m4i5FiVE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PV9t0LGVugwlrpLG3Rk9nigL/7oX7obZXPUX2Owj+F0SPF1exPmM68bpSU0PBvpo3
	 ItvQU5ZLwxhOaaAQiGklyVrJ0yPqojreMhJ/iD2A8GJzOX1JkX58XAYPz+Bv8ZNlil
	 2eLkFDRsypWL6W8HipDljTYsO6RIXBT3Hns1vZl0kTV1zAz4lgQY/BUUGHbGFK/pM3
	 S7dWxdevsNzXzFgooS8/kv5dHoYM6knY+Si7WEXFEVrApQYvmTpT09zjhS54q4AK+n
	 h8P7/GqPRdySEYF8V68RDf1G9cVtpaeFWpQfBvbIkwzZA3N2Ww8NEhFZYY9TVbsb+T
	 BysNGDlp6gUlg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:56 +0100
Subject: [PATCH RFC 58/83] pipe: serialize pipe_fasync() with the inode
 lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-58-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Jeff Layton <jlayton@kernel.org>, Chris Mason <mason@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>, David Hildenbrand <david@kernel.org>, 
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
 netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Jan Kara <jack@suse.cz>, fuse-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-unionfs@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, linux-mm@kvack.org, 
 Jens Axboe <axboe@kernel.dk>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=1466; i=brauner@kernel.org;
 h=from:subject:message-id; bh=At1N4Aw9iEybbXKmpOhpMd4beur1TXdiJ/6L+sP6VQA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYb84/e5QqP9OQm6nv1qmQ5+oocy9Ir9YcFjU
 7ZE1Y0FLWeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG/AAKCRCOsFbVPuyx
 LcXbEADajGOR3zlpdi7qOqd363GxEfUv+RaZIk1TUn+yeOoopoTBADySOGzfCogTIMcvP1xlnIb
 OWzcwPgphaGp2/46soPDxFwbjBHjQI14lRuiqTt3JPpyWGTwLwZYLOrIG+LYOPxKw4mWAeIbPBJ
 t/8e+JPlxKRwIMmfk/DowCk8DOIsHoldwyo2xZSZNz1BlRZOHmTVIxBr4pj5xFiFBYuecVeaw9F
 8m0gmkJlh6fwkLGqwfXJSF8O/ntMGnJJ5LpiKoecNEC+pwquAJzKe8oGFUWVki+wklAG/nEZNrh
 Ll13zLoQQ0ZuPLiEO5ikvDUhMxMBsJAgne4qJsuRyUqmx6MJyeZ2/1sVL3LntqzXHGnEI4wKHKf
 tBFRWn+00/XJWwzAbjBVYi+xxZxfIBfF5eYvl9xpvxaDX6fh6fBYKwDDEJyWxaSRCawSc7OqrSb
 liWKYRVx6q6pTb1YXWLSdnb1dFyV8q3X7qQeOjs57xrlm7oT3WnwZkBumdTY5z7ke3rn+hpI71+
 a4aOilK14sT4SzZJ27mW6OBnfGW2MfzoIVs+YGGiZud2Iiyzdmxjkqwp5FgHnm8rxctYaDbgTqo
 1rdu5HSnbnkNsImsyLFLHzkV33PZHa+3yjjOlCbaPOUxqDswIyHBZPlNAaY2w+gxXn4TPc9Opqe
 iZNdtejNoKb5qMw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7ADB8A0010
X-Rspam-User:
X-Stat-Signature: rq45dqckg4mcdaqhtrtbmpb8t1ebnet6
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621830-314501
X-HE-Meta: U2FsdGVkX1+G+BLBpSZs8XOOqN2607WYotU/gdFYuN/LBYOwLnajEEUWEUiNwyBrMO9NOgDbewoAQJ0ocWSNwd221ejvdk2Tp+BN9k9Qf9h3dIPgI6Q0vRK8UXopAK8M+QOd3EZYRRrpXktEzsNpqiym7lYhXu3AyZgb6++prRnIbIQSqzQWemHRAspJPDO6/05VGLOO+ei1YPc+UGKj/zeJiGwYpTcTvJIqAk+HgEnOpS5JfPsDuJgWya59pRzNR1CjGSfIk5NO2wsSpLM04MtUn7dE/xJxJA02SJ8YbV4cmFKVZls1mumRHXg2/CVlsWPcP7kXMLScqu9sKFrFc2dLuN+Fw3uYr/Te/Ju5AcYLoPrTyYk6Z4yfA60k7dBSY/3sLfblxoY+kI+O/HnS4tRI7+CBIkSPd76YFsOqKM4wBomfKn3+vNk2DfngmhYBkk/ZB2ZVAZSiCyOO3XK8kQkrhwu0FdQKu5Okkl28uLfzyytqcdKhhe+ufkgPyaoySy6UFTHnYaY7LNADF+D7SDzkf/h1LmzYSQfgqyYLJIL2qMXU2uFN7Xxh2n/GCnDFmSKs+C5lGFOA8ftKKRb8FslDAW/nhXE9916Uox7yZ+m4JLq012GaYBQHOAyXK6auWU9w0gw91VNgx/gjMwOvqQ8Gnk4heTw/KjTpu+HNw3a3r8qtBqy3KLri+TF/cjhZ9X+qEa4JcyCWwcOd10yzfSLkSQK0rWVvYXEjFbR7P65eYMhwy5JPZwD8yQI5QiEH0UTFGsBRvnQqK9WTxgmfNs3ptsU2OP6HCS48hV7pQQ4YKlu4khGDowI4JwVeOMQPvmbl7mx9GIer+ww5Fe4gi9NmV91xQDfPSH3KW0PbflEQk5yJ4SIfis4+zEHz0bKMJFtpjwVh0nULLhCDYdZdEtxmhx4EkEIl1Zv1T0OONcwA3Iny+hHl/eTGM4CkJiaF/xDoP7K70QmE5907e/W
 MZ3ReMed
 TlmzLvrpmjBUt9MGknWIY6vywmzoMGSJjmi+yTyr+B7JDV8We+nXoHksFpxtVUhzM0TyQL9l/8CTj09YrBUZyvmzV2t/YD+hCxPRBuEFexAa1mjHbzS+kXVdiGliJRaIuvxngEpfbmPiRq01kuYNzec56S+BAECwv8MBM/KdhYvb2JUwiev4ysWhvWcifebnoutoIpx5QY5/a/CLHmsZc1u3A8fcMGh0d8YRQPnNfOv4NAS16S5TPtaeKl2PAfmgVCR/Q/2ZsqHxQcdpPfXcB298dbbOARMVCV05VPw3N1xsHrH37dNa1/YHJYtWoH1l5Mxy+oPZM+aPXoXZE4Oh/nTER/9GmaY+8fel0bonEve/k5IdgKYe1ohui6opQZX435ju5Q+WXxp2MWVh09h1DgbMYsj0InbMESjs5eSwlZHlMOl/oBmEYaV8674fLjRv9tl1c9WbvyFz7QraIvUvLGmPSWSfo8ytgkcqzrdawwhx+JgKBhA0ikyUwqYH3e9EmlUNt+uC75PxCm1Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pipe_fasync() calls fasync_helper() with the pipe locked and that
allocates. We don't need the pipe lock there. fasync_helper() has its
own locks and kill_fasync() walks the lists under RCU. All the pipe lock
does is keep two calls from mixing up the entries of both lists of a
file that is open for reading and writing.

The inode lock does that just as well and tasks that read from or write
to the pipe don't wait for it. Use it.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index b0dc3e2360e6..8d60b0af080d 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -1781,9 +1781,14 @@ static int
 pipe_fasync(int fd, struct file *filp, int on)
 {
 	struct pipe_inode_info *pipe = filp->private_data;
+	struct inode *inode = file_inode(filp);
 	int retval = 0;
 
-	__pipe_lock(pipe);
+	/*
+	 * fasync_helper() allocates so we use the inode lock to keep both lists
+	 * in sync.
+	 */
+	inode_lock(inode);
 	if (filp->f_mode & FMODE_READ)
 		retval = fasync_helper(fd, filp, on, &pipe->fasync_readers);
 	if ((filp->f_mode & FMODE_WRITE) && retval >= 0) {
@@ -1794,7 +1799,7 @@ pipe_fasync(int fd, struct file *filp, int on)
 		if (retval < 0 && read_ret > 0)
 			fasync_helper(-1, filp, 0, &pipe->fasync_readers);
 	}
-	__pipe_unlock(pipe);
+	inode_unlock(inode);
 	return retval;
 }
 

-- 
2.53.0


