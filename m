Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6BBF0606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 02:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Bbu9+m48
Received: by kanga.kvack.org (Postfix)
	id EF3AC6B00EF; Sat,  5 Dec 2026 21:48:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EA4516B05B1; Sat,  5 Dec 2026 21:48:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DBA1B6B05B2; Sat,  5 Dec 2026 21:48:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 96C786B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 21:48:13 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D17BA806E5
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 02:48:12 +0000 (UTC)
X-FDA: 85512024024.16.D5FDA8D
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	by imf22.hostedemail.com (Postfix) with ESMTP id 64A30C0002
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 02:48:08 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=Bbu9+m48;
	spf=pass (imf22.hostedemail.com: domain of zihengw03@163.com designates 220.197.31.2 as permitted sender) smtp.mailfrom=zihengw03@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796525291;
	b=WezcwYb+nse7GhM6aRXo08xqdVDBB+EAWbasqWanZ9tww0VQJbBvdwxReVzmJgxN2oMfSe
	EDmJU10c12po4VzOr76dP8dLZVUhE2z6Oyv7Tn2gN44Uhxdoob2huU+gRYh/Aso66t+MpK
	Nb5lfRYNaiOaQY98pSgo5YRqrIkOGpA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796525291;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Vww/jrMWn39jL9A428Rz5gMDRZQy5P2qfRBx8BMtHVQ=;
	b=LI1bNOefdlQnT+bZrEbSM4C8FILUOYAqfcJ4xNGW+ejHZrHKC24NbuDS6v6L00phwDsDHC
	Suw+6F/1fs6btynvCRczQVTyK5/YtrIm6yR+CLp1t2qHrYw6UFD1HA8MOtnVypdJdBQpT2
	xA0qhM3n1min/rkvZmjX2cx/khRg7+o=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=Bbu9+m48;
	spf=pass (imf22.hostedemail.com: domain of zihengw03@163.com designates 220.197.31.2 as permitted sender) smtp.mailfrom=zihengw03@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Vw
	w/jrMWn39jL9A428Rz5gMDRZQy5P2qfRBx8BMtHVQ=; b=Bbu9+m48LkAi5njhBH
	GkEykn732hR5DZtWMCwKzkFbPOhBrBlJllzxQgZV9wdyaT6OaxXkIpTT1j2AGb6B
	2laTlMzWfJNq18GUViygBASvGKdUc6sV5vLa3NP51UK2Thq2kXS647BzzWMNOPxr
	5PMADntzJmWH5TWLZU4Kdasxw=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3n9XfzBRrwhy7MQ--.33725S2;
	Sun, 06 Dec 2026 10:47:59 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] lib/test_hmm: hold devmem_lock in dmirror_fops_release()
Date: Sun,  6 Dec 2026 10:47:57 +0800
Message-ID: <20261206024757.25256-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205155023.075eafd003c2d06fee0d88c3@linux-foundation.org>
References: <20261205155023.075eafd003c2d06fee0d88c3@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3n9XfzBRrwhy7MQ--.33725S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU4YhFUUUUU
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7R9KmmsUzN-jVwAA36
X-Rspam-User:
X-Rspamd-Queue-Id: 64A30C0002
X-Rspamd-Server: rspam03
X-Stat-Signature: popsj88simrhrxu587gqgb9h4gnbw7tj
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796525288-307541
X-HE-Meta: U2FsdGVkX1/3Z3ub+BSHU4vZlElcs/GFNHKKA1eVZfR608aV+7MqKM8rpTOwikD8vccvXABSHdtjVwFsIecja4srf4Peqvy0qG0ac7MfhrjGsFkJq2Gg8XeFRLY1LDZZFnOI6M94skhM3ISL9ThV7cfywJgHmzwFFOxh7Lz8SymYYmUBGuuhMZKkk7wqkZcIoCbRDwRGWcI5Z8p5f7Mlrv+WijnKYUq61m3+lLzFhfmWeE4qemqOC0+Eh4AtPELscpZkwSPmO7JNOTko4BYfOw/JjyDO7Z8QCqDd9YTXRDisKlMOfa0UD6PDUfpS+xHPavAR4ICvRYAIUqxSplcWDpcj/V/D3bvQ/sNAzAqU6NkoUh0hoazeLDRCt5LM/xkkSSQieCw/u9YYoKLsBceuuYfDiykUpQPUyH6P+cO5SkvwF777HJMCmUBPBpDOPgaSfsoFW4IpEeO/AgyUJ5mEHX/FApi579ij/3zPvj7JCFvoD83LkU2xINeGU3+zSaCajFmU+0EiaGVxtpH6RsCLj0Q1BtMAMPICEgw+QGFstApsrNg8Wahd3tGpNHwca4RgzdEANhopprOIPz0miY5Sy2zVo4b0FpO8V2isaalLE35XcrFw0nYBNYCUTlHpOzVfC/tKzAv2wIzUjz81uIU+EtbjNcNwH8Iwsltx2WPnNDCvW5ShojNvKdeBTbKFdTe5aue/aw5Ckdy6hM190G0EG+UvPA3jdThOtQZYNGktWFw9CyCD2SSv4LpbNNi31XF6kkp8q73h6DnzF4jA/iHoTMNGQq0dpSNLAMCYI1H7FW5g37MZQfmUuWsvaoKCu6zZ7fIvS4s5sIcpJz64mVmMTX+bolDxdQt5FcZTfiW8IplueYaF8ZyLhyg5fOblRAvyO7t2rbOBpVowtdLUOg30YT+bIasmLXFk6zKfABmLfaBZ88Z0YSwJlllH8cHsNQ9W7QE2wsibwMuTueiybWb
 xsyh/dkn
 HB5H+Z1K6rMFjgEqjSHS1HxvzMNCT9TOMqFfxAR5GrnjAI5zi1VSMglNUIP1+tIk7o+C8nE39DJ1wJg6kJ5FUKKBVvYSeGNCEPq3F2vqPCMQukHwZu/rvGk5Fmfud7K+3JG4nu6UKE/xrqmk6s2t72+9f4+asGG3r/+yc/JQFCvF/MLjm7yUa8eSVyqB1EYEBDw5PxTv7Jg6WM6nM74FsVyJCXPL3f6Zq8cSatfob325j0xu8FsfU+WhlmqQTS8whld/jwMMX9TkTelpG+8WZlvRAlAIqelRa+4DhtRF66wEkGITO8BxB1NsxK5eUhMJUEj2OtBXh6IVKHek9kimWT2NgGRSPXt73vXKvQZ+t8mVWVf3vqypXo0hTJ5sftpSsVb5UxTItRqB22oZMhJALWCcI5Vl6gSZt9kP3sWkR2k6ugUcPU7KFngJdW4uUOXJ8K7L8wGwI/emFab8NbUf1L1vNLSl7djppB7qK6k1gauVPkUrbQHJlRj67CoZ9q4CkUtGR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 5 Dec 2026 14:34:01 -0800, Andrew Morton wrote:
> > Compile-tested on x86_64.
>
> That's a bit concerning.  Please find a way to runtime test things.
> Your LLM might already be able to do this in its own sandbox.

Fair point, thanks for taking the time to A/B test it and for the
follow-up fix.  I will make sure to run runtime tests in QEMU for
self-contained modules like test_hmm going forward.

Best regards,
Ziheng


