Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6176606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 06:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1i81Apv
Received: by kanga.kvack.org (Postfix)
	id 115476B05BA; Tue,  1 Dec 2026 01:27:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0ED056B05BB; Tue,  1 Dec 2026 01:27:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F1D3A6B05BC; Tue,  1 Dec 2026 01:27:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BE68F6B05BB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:27:50 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2F6B140590
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:27:45 +0000 (UTC)
X-FDA: 85494433290.22.1497432
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by imf05.hostedemail.com (Postfix) with ESMTP id 7D819100008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:27:43 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=F1i81Apv;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of 33WgOawkKCEgzoxqr4kxqqyyqvo.mywvsx47-wwu5kmu.y1q@flex--penghuang.bounces.google.com designates 74.125.82.197 as permitted sender) smtp.mailfrom=33WgOawkKCEgzoxqr4kxqqyyqvo.mywvsx47-wwu5kmu.y1q@flex--penghuang.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796106463;
	b=18/4PXPslr3T0ZRojbMezXmt8f5G9E6SO2SzzcIUasSqF2Pm1YNq7+ySpAtgbMMKILx9ka
	yLSgwhCm0DHHE+U0p5eUhtJ5dytOQDFDbD6JhdZu3//sAYxVW7bZ0g8Qi55um84uEfsr16
	5rqy7jN8bjYkYSMLyJZzeehOWEzMfxQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796106463;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t+dD6PB0OiPe+1mVASqCQmrpn11VGGUuwaXFSalu92Q=;
	b=MY1AehH4LAxNPcBUVm9MVmRPvANfIm2aeV395nxtZC4Lzir51KZGblmZJHZNjGzIF0U9RK
	ov/MryUccYPbgJx4qPCc+swA+vQD26HDQehsZ6QJbw5MbpeGZ8ys5L+zaPQmCIHyjZdXMn
	Ljjcg1bJV1LaeNgyCpv2B6pP6N4nCtM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=F1i81Apv;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of 33WgOawkKCEgzoxqr4kxqqyyqvo.mywvsx47-wwu5kmu.y1q@flex--penghuang.bounces.google.com designates 74.125.82.197 as permitted sender) smtp.mailfrom=33WgOawkKCEgzoxqr4kxqqyyqvo.mywvsx47-wwu5kmu.y1q@flex--penghuang.bounces.google.com
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386ad819860so6488428eec.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796106462; x=1796711262; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t+dD6PB0OiPe+1mVASqCQmrpn11VGGUuwaXFSalu92Q=;
        b=F1i81ApvyiW9yvGKYebugj+gFgfyKeIvL2OHv7++a+IpFEKZ9PN8KMsea/NGV5SGYo
         Tj7khnkEqqH/meCY87c52Kn8I3tv2gGdK9+gG6AJAjEZDNNXxsaBPNQp4iO25OD2CMFj
         A32dS7tcP/XGZ3jDhZda4jBy/JhADpiKM4Topvn/VrdH2fJ6tTS1MT1PUP81i+Uizg/i
         NYOWHL6Ir3G8QAuW7cjaClSGRMEmZ+ZGcSyDVGQz9gLBztGVT/JzaWhtkE0vKZIpIyeH
         M+kbe+E6Z5cXd6M5t9MF1P4qbB7m5u/yp56SZnyi+v8DoWowHnAS/0X93DzY/yLrN30v
         /2KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106462; x=1796711262;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t+dD6PB0OiPe+1mVASqCQmrpn11VGGUuwaXFSalu92Q=;
        b=St/28SRFhJYROku4MaNo79DAuSXi2GeqxuAaKCHxMVar3UkVIVNs+w7LD+EztnujzI
         OalwRMjKPG3OO6Few7Wd+dPR66StE6IBXTMeWhjdlSOAxUDB3hNm+W8ZPa1pN50/+chC
         14r3GaOzvvAWcQpgH9Rq42TZqnjy4Q82skbF5Os3LnDHxwvfQL5mN6/o6I+oISjtRBJb
         g3ttsCTK02NpWX7PZGz7J4XXUkdeBAw1VjJ1MaPR56fOAbD/arXBRTpAevzRsLuQmgFd
         LtBWxEL9PAJSLDx26WkaycEtn7lTCNotU+OhNXTae5EL5a8t1HZLuMJKuX1yQTYscxZq
         dXgw==
X-Forwarded-Encrypted: i=1; AL+hErHEPsiIzxnWB7JEspyn0EGm0mD7SS1RJRoUxscDz+OCmkNDSQhAuoqWgpbH6d6FKsnUxSPZwV1Veg==@kvack.org
X-Gm-Message-State: APuU4Z8+t6r4puHVxY1pmEwPKimP2okmmnB6UASSMn3W3q3j3UkXK3ny
	fvwKA2SeC/0MSjTrE0cx9bJBS8PXEEz4upbaIvSY2eSzotpDuG8nY1Z7Zuu9L+zX7dAnL0abhJv
	yMzYh5MKNGR3Qrxz4Gg==
X-Received: from dya19.prod.google.com ([2002:a05:693c:6213:b0:381:1c8c:a899])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:87d2:10b0:386:effe:512 with SMTP id 5a478bee46e88-386effe0580mr12296952eec.32.1796106461910;
 Mon, 30 Nov 2026 22:27:41 -0800 (PST)
Date: Mon, 30 Nov 2026 22:27:29 -0800
In-Reply-To: <20261201062738.1047159-1-penghuang@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201062738.1047159-1-penghuang@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201062738.1047159-3-penghuang@google.com>
Subject: [RFC PATCH v2 2/6] btrfs: untrack i_rwsem before io_uring encoded
 read completion
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Peng Huang <penghuang@google.com>, David Sterba <dsterba@suse.com>, 
	Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: npm9kgqdstwm51f9tro97ef31ee9ykwp
X-Rspamd-Queue-Id: 7D819100008
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796106463-80573
X-HE-Meta: U2FsdGVkX1+Ftu0Elk236sh+poPMqXg+R/lNTD6s2sVG6h0eR4DwwDJbPoi36seLqmYxiyNLZShuCRGK5u9+ecchTN7S6Z5fuzxkXp3ulNb5uaVQ069efHixfNn71TdelUiZtx02G1zbDN+Anhz/Dx6iirdTr+21KjtZv9hk/fr8EjgC25LUNjBD27Z3OvKvRKuMzxQRH3FXXh9m3Z+KqLov92kDGX38xD1XEBBKTZEO72DclcTu7w4MZRNYOV67gs+7//0wNJwsT7aHWqGCzGK2DkteaE37yJ4eBAgHc+Yxzb9Eeolse2KLAc2cA2vyHVQtEEBIWy7OY3SQn8jjnTypmw0ff25I7BV8E+2Ho17MN3h3yLz6JHumuepi9zstlT9EH2imFm2544PkJIS+MYfzxgl4hBfBKIAb4rEgIyepMmDrGJNZGg/hGwJVR5+Nx49E9yOqVhlnEdj5HSHrIAMi8ZRAFAb2UeZjbT0z42mbvaFFN5AWUEFcI5RRa2l/AfMK1cVsOeb1rVpqgihwLMcH1bPlR95aINFxuYiZB1702YDH16+10jzOEvSFks7UIqSdOxd9E5mTt5xSwvwCC2WyJwXKHujrNAUDPyNl87XLZbXl8pHQdzlBZuOLFD62AKvGaLthddn/W5+FpCfDzG4r7L9RqHtnu52dOIAe6qIPLFrTT8znminRdkfy0DpyyY0HnIpUSK8Thr0cbyVngeNCGpalCGw5v9CkV+Q/LzZk1JhmCvVN1JwrKJ9xwKDwPBC3b+Rg6Ei3l2D6JQRkR28xh0uE37kODGgmC8lXZZVYnq4edS3Te2/fhu3vvUadn/86WS0jL4KZHB7y9m9ArSwhhk+vHQiJb/7momNaS8wAY6XqmQu2cFhrDw7yXqRL1MAD1PpiSnz3znmeJrqG9Zrr2ZTHA+4suwOJuvdncUudfw5EuLEb231kIdebY1mDy33xnOvcWCavS0i9fbh
 b4gI8h7Y
 rclAJlG4WQxJXBWSLJEINx00e0duNVdzqWmkNw3YhUnGKIryaIuBr70g+qavPpZEDN10E5HpHf1c0JbjDIrZljiCIRAgROvu91Ajkm3oW2ixT0Vzq8W3ibcprwJ2lTZZIRQi01jYrEG5WiHghIYwFoofitPiyQvRCddNT3TyghX84BZ3jBaFZOp017D+2uM+9DL1mekLN5goGfi+aWYkNtrTYfWCXWNqnG79foiep/2BO0dymdW/ecAXNK1AbjTJ0oQwETbipxhnGWL/tMRp6PkyrrLvS/yeaivBMVLbont0Aq5uqMSNk6eUwBhc7zmwfCteN6CEMfOLBdaDKXAaKcmbLWTTL2FHGU5dSZChWySZ67FOHe3vyZkqJuFKKUsf4MN/Lx1CvQB6WpooGe7xUbNenfxmwbVrv61cG6CtMuqoJ6P2v7CylYpM8jcRpD1tpP56aHeHuUFBMMnEel0ZPO9gDVeUkD3r2bvTpcUqoRUxFY1/pf2YpzybPQpXk5/ejNDI888n+PK8phqyR3qB4aYWtaHbWnispJmRCLGa5RfJCF8QOvLgHrUjGhaMsF5mlWOb66yaMkQGcUj7Kt/oNU9lSSAImeroDtfqMsdcJTeSdXSWG6kSv9s6lY1E9vTTSoTSvSLRjeqwpH8nW2KKtnJ3CMusIqkT3/FgSUKkGBZ4ajiX/j9h9QGyfnsXMkq5/oFHLVDKwAZK33K3qnLZ8Pvgknva6sAVYWyZ0kaQzlYuvU0iv7BRULOxYGDOoHLSCiQUnBR736zoJ+C7CO3zUCFxW0L++xyR7U491TWuCAktCv1LXr1yf5iAtXYCXyLtsuOtMvbjlDKpkZpQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

btrfs_uring_encoded_read() takes the inode lock shared through
btrfs_encoded_read() in the submitting task, but
btrfs_uring_read_finished() may release it from another task once the
reads complete.  With CONFIG_RWSEM_SCHED_BOOST the submitter's
held-lock slot would then outlive the lock.

Call rwsem_boost_untrack() in btrfs_uring_read_extent() before
submitting the reads.  If submission fails, the caller's own unlock
simply finds no slot.

Signed-off-by: Peng Huang <penghuang@google.com>
---
 fs/btrfs/ioctl.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 6ba883db107b..073450a6df95 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4725,6 +4725,13 @@ static int btrfs_uring_read_extent(struct kiocb *iocb, struct iov_iter *iter,
 	priv->lockend = lockend;
 	priv->err = 0;
 
+	/*
+	 * Once the reads are queued, btrfs_uring_read_finished() may
+	 * unlock i_rwsem from another task, so stop tracking it as held
+	 * by this one.  On error the caller's unlock finds no record.
+	 */
+	rwsem_boost_untrack(&inode->vfs_inode.i_rwsem);
+
 	ret = btrfs_encoded_read_regular_fill_pages(inode, disk_bytenr,
 						    disk_io_size, pages, priv);
 	if (ret && ret != -EIOCBQUEUED)
-- 
2.56.1.839.g22a8290db9-goog


