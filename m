Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88FBF60A5BC8
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opX23Z0X
Received: by kanga.kvack.org (Postfix)
	id 766E26B05D7; Fri, 18 Dec 2026 14:19:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 717896B05D8; Fri, 18 Dec 2026 14:19:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 606A06B05D9; Fri, 18 Dec 2026 14:19:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3A7126B05D7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:19:34 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B537FA8026
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:33 +0000 (UTC)
X-FDA: 85558067826.09.7534504
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id DA3E8A000C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:31 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=opX23Z0X;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621572;
	b=iZYfbg4Y71SyFjkQShDepZ8dpAjmkiOGk3zXB14G5f/3yGL5JM2WlwXp8DiMvtzI1djUPa
	P+2Ncry/HLWy9chiKl0M5c1RCo9fpexBMw6+rx0qC1fiLSFyYhMX3hfyGv24mBsIpR++25
	eoLLMqpfnfgpSS60qs9DFw6FpnnIdsM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621572;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6Ss9Xr0Z0JNtTTCqTWpbgCJo5dziVyNyTtFH4WfPweU=;
	b=YIwgrOsHXvAXSbfmLqz0RbEu5z9qfrdy4Sfe6TpC53NLDz1VRN3QnnM9FTTW9PZ84AX2jN
	XD9JDN7uXFqJhhyyWKWoJzyRINAncOt211dm8Afxfa79t3B6CsdqCWjLDoXWPvFpX/iMB4
	zmBUloWioHDjU8K7mhwVpQjhJJEW2V8=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=opX23Z0X;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 360E241616;
	Fri, 18 Dec 2026 19:19:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98A3A1F000D9;
	Fri, 18 Dec 2026 19:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621571;
	bh=6Ss9Xr0Z0JNtTTCqTWpbgCJo5dziVyNyTtFH4WfPweU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=opX23Z0X46dgdiNSb53QkeJCWaEuJoa8+U4Q2zC1jE2pDICN68cHvRDTlU/BhD8mi
	 qJXGI7pfJN21T+I/vTaU+ymW7jZfRAeO1I1+Vv+rPYqO5V7vMHNNeJIHKWvJcfhsm0
	 mQbWNzzsIkhE5QVeZr4qTaErybf/XJPe8pCDpKVCaCwt19u4HrEtWQ4dF5YlyoT8oL
	 OtJnRQP1EkX7wLoL4QdLS21eTjEfEJHBF/tXgzTuRR0sDoSInHRal5Fqhun+BUijO+
	 8JYKE+3RIMY97XNGiPmx5F42LSTVl/7Y8TCa1lPt+/83+5fN6j39NZuDOQh4eS2Zu1
	 O3TtXqcdOi+jA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:02 +0100
Subject: [PATCH RFC 04/83] net/smc: account for the first chunk if the
 second fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-4-363587629cf2@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2484; i=brauner@kernel.org;
 h=from:subject:message-id; bh=xpatf8yRgxCLm/W2D2NoG8j2FGZq3kRYhj7JIqQLasM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYakBgIsRJmSndHgkFPb8a1AZxS7161SG7+W8
 Bv3Pqmjz7GJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGpAAKCRCOsFbVPuyx
 LQKJEACK/R7/Xoq76RpASQmIrFKcAbSNRswMboe/kDJT4wNXdov+y4VdbuLp412e+Orks7MLPCF
 VzR/o9fnX7qJycCXPwGp3eIxyqJc+1tD/rpEiaBCv9TI9xylRlQt7qWcaD6WBUJCL1fRpWRcy4N
 MX4UwSh93MHBCuN36plf8B2Ama0eJH4p1tONnH0cd96iAi3qDb8+DeXzY9C6KUHitwV0OHAB/+w
 h28H2osa+CeK3eNtIKNgg1Zi5HF2riOgM2526oreJhwWmLAjs4nNu4+9MP+WNuCINAgrl8LiFPZ
 gIrM6z7Vw87PZLXuxhrB5isYDUI+AG/U0cBqZOp922f/R+jb5HwztXG2MfISXj0+u7sRhwIUPkW
 mFKOLzK9Pt0hEtHLsMsaNR9GqMr4P0VBT8peyYZWdPsUSzS7GkcUWHa722JdCxulCJdoY+HyG87
 U9PUBcoXcnhlaOAQ8xqVguwjkgLxrhatOIyrnX0nyCGdBTsxI5eREZZTHHWcKHkLftiUDIvTS/e
 QdIk+jJN6wLbI+S9u5G4VIDq5CLGL7Lj9TnMZ2Jh7R88M1VNsx+HuQPahlwgPSKyf5dOUIdFtvg
 uYTSrQHa5JQ691zDFTj2U6N/uYWMcdT8u22Nv0wlrDsnMVqxUJAsFHLtvrArW3nMqPcAJbYCfTi
 DmDTzA3xubZSslg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Queue-Id: DA3E8A000C
X-Stat-Signature: 38ymyae87iu7hyqpi3phfqrh8z686fxw
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797621571-639700
X-HE-Meta: U2FsdGVkX19upubnFGpm8Ru8Zy9hV3nZvC3cfofzySppKx+YryeaObIfWlL7enbKj1DNJCC+nHM/sJS+jlpLWK4SMO/igdE/kG1SQyNXF0oM4iORX2EFsodETodwO49aAZkRWx3z9APchtULe26fRg04wzKdqmrH+L2nXtyb3ZTP04S0aXnrjFfmV4xuMJ0Df5Wh5Fb0a0X8JA9LfumM7xCZS+yu1D0gH4iWqiQbX8rFziF6PgRndSqFE/KWxgk6d/eF9Wk2aZCsqd8W2svz3k6uQR9jP2HfE3HFcAXbkLNNvhYYEViMs0UotfR3lfkIhzjYt4KENExjoOa/cTXwkg656IFT4M0S45PYdaoTzA+jY13lyDcKaogAK9vyCf88R6ZDmKvcp6spM7YNhCMXHCqt6vqJiFbu5G6++YgQeP8f2nKaK35AgwYaz59iP028Euw1Q6RXqecyWl07SAJNN7su/rreIrEqMVEnfaJY3LAgMRrbSiPhlZGpCccYWOKBzX1zU3AplKYgc5bqNCoOtmN5TKFEk4Z7DRMPvtVi7xrkgNeRXhjRVTAw5K06ZW3Usrh59h+vcMakVbcmkbGcaKk2S/eHSdO5J76HjcKtUFzj47byW/5uRjYhfEucEhA9jpdQnS5tphvh7fllUu9+MurOCaIYbna35W/xDzNBJu+dTVwj9d86N8shYE5ufD7aMMSNyxxkDK4S+uNKB0HhvcmZxyQV5xdPxrFJuUs0Mvz7SCFtNC8tpVgg4IF9xeD/TyODRDR0F5qsVpmbeb2E1L08elNWpZWigSW1VM9oQHvfmkJO71lg8G4Fa/gzrxqBfIS3XJUbHuEEXs5eg1VqcUzJR95B44UzMtGiL8NHjP0it3xwV1/iap0KWdg9kC9urM6w6wDPS0tEMa0ZHUfx/Uu5OGDyp2JhFmUiPHQqNmZZ+m6TKCr1GpoZLQ76OpGQeI3pwg1RbmKg43eC17N
 XhI8qj67
 8aGh8mOur6YlIEqPrlbHkygqmchwWDpLzUZ7AaHoOj3vJONAOHwnsidsUtF96Xxaba46uTO5jRRBDtbxnXCC/Snmw35MrGuHTL+/6RioLmvUEytlray1Alm9FzupWYgehesqS04NGEcjgHIHada7K8J5kbP+GOyX6jeRVfsjeSOGW6f9K4dZQW+hPovBkYst2Z+SsVVCCCDOkZCw7/CF6JRM/d0XRj1KO2kS5zCOXh0AjewOmbhXQsREC3WYXHl9wcFKUAn/B8sxpBF4kF9XXPPcn7fUL68PBIDA6ZD5kpDAluX87JRFnkCiSFQWaURDvF0quil5m+WUtq9CP8MDtB8JY31RpUfyOS/B4C++TbRn+9S5XSxoHi7xq56CdqPLrvzZY5HGioQCq4xkqrG1oiqMnGhER4oaGZW7zPzN7UC6ehW8uRaY9qGmNWH5e8KmN/YJC2ZfxYfLkiTvqPlcghnIp60hIfDl/ibSddb+7v4ToNNfA6KPILxtiIQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the data in the receive buffer is wrapped around its end
smc_rx_recvmsg() reads it in two chunks. If the second chunk fails it
returns early. read_done counts the first chunk at that point but
conn->bytes_to_rcv isn't reduced by it.

For a splice() the second chunk fails if the pipe only has space for one
buffer. The first chunk is in the pipe and conn->splice_pending counts
it so the next read starts behind it. But bytes_to_rcv still counts it
as well. So the socket has more bytes to read than the peer has sent and
it hands them out as soon as the reader has taken everything else. These
are bytes that the peer hasn't written yet. And once more bytes are
spliced than the receive buffer holds the next splice() starts behind
its end.

For a recv() the second chunk fails if the copy faults. Neither
bytes_to_rcv nor the consumer cursor have moved so the next recv()
returns the first chunk again.

So if the second chunk fails we account for the first one. We reduce
bytes_to_rcv by it and for a recv() we also move the consumer cursor. A
splice() returns right after that and a recv() returns what it has when
it faults again. This is what commit c0703534b223 ("net/smc: queue the
copied chunk when smc_tx_sendmsg() faults") did for the send side.

The selftests for splice() from a socket that are added in a later patch
have a case for this. It sends 1 MiB in pieces through a pipe that has
space for one buffer. Without this patch the splice() behind the end of
the receive buffer returns 4096 bytes when 33 are left. With this patch
it returns those 33. This was tested over the SMC loopback device with
KASAN and lockdep. SMC-R wasn't tested.

Fixes: 9014db202cb7 ("smc: add support for splice()")
Fixes: 952310ccf2d8 ("smc: receive data from RMBE")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 net/smc/smc_rx.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
index 4fc91a42f973..55cb224b9058 100644
--- a/net/smc/smc_rx.c
+++ b/net/smc/smc_rx.c
@@ -527,6 +527,14 @@ int smc_rx_recvmsg(struct smc_sock *smc, struct msghdr *msg,
 							smc);
 				}
 				if (rc < 0) {
+					if (chunk) {
+						/*
+						 * read_done counts the first
+						 * chunk so consume it
+						 */
+						copylen -= chunk_len;
+						break;
+					}
 					if (!read_done)
 						read_done = -EFAULT;
 					goto out;

-- 
2.53.0


