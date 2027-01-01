Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BCB7E606A31F
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 13:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXOr9rJ5
Received: by kanga.kvack.org (Postfix)
	id 8CF9E6B05B1; Fri,  1 Jan 2027 08:31:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 880196B05B3; Fri,  1 Jan 2027 08:31:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 796256B05B4; Fri,  1 Jan 2027 08:31:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5D4426B05B1
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 08:31:26 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D72BE12043D
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 13:31:25 +0000 (UTC)
X-FDA: 85607993730.22.2DF8E66
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	by imf22.hostedemail.com (Postfix) with ESMTP id 1913DC0008
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 13:31:23 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cXOr9rJ5;
	spf=pass (imf22.hostedemail.com: domain of vineet789thakran@gmail.com designates 209.85.215.171 as permitted sender) smtp.mailfrom=vineet789thakran@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798810284;
	b=Vfd4xKwL6LQHnBBQ/4Oypn1pkHz+Aog6hcw8iBh1RaJcEQjkdCCuZfAe57m4DZEMwSjomv
	rkuVtJ7tLS4PO1Fi7Uvhzfq1CDZfUXccerwMgjHM/OCGg8UrMxVaGKWvwbWl/1rlpAGcwM
	xpC0xb/P1es1RdRkBM+rxtnvptp+uLM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798810284;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/Q11TtPUO7L6JPRwQNZl8r8hpxR7ZVXnYVNHWJorPko=;
	b=rw5tWXG7oiRKSqZa/UYCUGBVXEDzZF6vqs4lWaxsEs3TVvc8SJ6dMfYufdFLUeFkKa1QQY
	4PKQFmm2nXlLmcMDDD0fYkwCoc1IJrCTIJxUNSsCBBqyUjh+iaJ4Lex1OEYYvWyMHUMcBk
	v8JtxKfXeu9tqGT5OKgBPJlKwdpH9JQ=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cXOr9rJ5;
	spf=pass (imf22.hostedemail.com: domain of vineet789thakran@gmail.com designates 209.85.215.171 as permitted sender) smtp.mailfrom=vineet789thakran@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce3f051738eso5087164a12.2
        for <linux-mm@kvack.org>; Fri, 01 Jan 2027 05:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810283; x=1799415083; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Q11TtPUO7L6JPRwQNZl8r8hpxR7ZVXnYVNHWJorPko=;
        b=cXOr9rJ53eq1vrqdajcSs0CVlYjnJysPiSVDdHiA0u1ZriD3jmvRBn4rl/9dyYCVzE
         TXPgAznCoDQakLITs9gHEchK0ZP1Z3rdVErVVqNUMhQS/BDIVUChvFFAQUwaVwzx7dcC
         JcyifEUFkt4gHoTGCJidMENByq7jPcnPNjcE5e7/G8yTybbdFEMYqjUwGfsr9JCmDS6Z
         ih7SjfH+mgG8fIN4/QoF+RmMlchjhAaxsqQOu06AFoBPMuO/yAbuMKPaSZiTW5ACp15M
         CceIDoNX8lOejIsRLLUfj0EB21+wrhpGODCCWd+uQmqA/QcRM8gaJ+I6OcCZBQYt5AWr
         FV8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810283; x=1799415083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Q11TtPUO7L6JPRwQNZl8r8hpxR7ZVXnYVNHWJorPko=;
        b=lXEbnrteQvROzd1+cXwrLVxJp1aC1kzgnbTxl07NzTJiCH3Jb7FWYwKDP5tTG5QkSz
         HJXSPmT9WVOHmUKLGa4tQio9JxAncQartt0AlQ+qiJSK5oPDzRa3f0avYIxHTxYmCSv9
         Eo37x4uMNvwUTSR//baWg+kX+IYrf3CYXf7zDaguYdBNH8YXGSWrU/KcZbzwI/FE4jEv
         lzOmdSoZoSiv/LaUOvxGQEn6eUjX/m43L8pvLb2wIFnil6Xrj4U+ol50mIDXnTRLWG0h
         DxdZW5Jt2Cj3yjAJLSynhrdR095hlgw2AZsuyXKf5YurbEjl3O/YeMWBRufOslpnHF72
         Bqew==
X-Forwarded-Encrypted: i=1; AL+hErF2TnEL0q2N3HcGkeBRTGz3jHaIjhYbUwkPhrC76ftD1AT3+4qdxa/MA1SQZV84NPs88+z4EnAVrg==@kvack.org
X-Gm-Message-State: AB4q+uH2DAxjkYUtuhZuZiF+2MIAaPKr/ve+5jfwJaY/vzvYoXPUuK0/
	Eqmg8jzu5LkGTKVO5TWJkNuP0ps6kgGwhoup3Kn/sROj33xHrDr0ANsT
X-Gm-Gg: AZFdTZfm7bkuZSpb9mTXIPaArAfk7PpMW+ZQYl5TMDjn82N9D91XBTTCc/ekF7+VfgR
	EurVNksoN5pmb7QWVCw2lk6SPHd2SM4uAdLC+n2JWshYFUOezxeFwgKJTPaCM2jUkdZjCVX04sE
	Q9l/1udP+vbpRibnLvGShStn/fBcm5AzFGZ85jUX0Ar7YADPYg11+fZpmRzTu0dpf0wwXTzAeZp
	Um/NoRxdR6npLG/i/FGttfTybeq+PK3eVu4Cb1o3EbGuMXPU2qQwJBf1RHhZZntt0hgrqPe5iP/
	H89yMnF5Jf1zw1GiqAXh/MRkhjSwix9L/BH5RE60eKvq5qkEuoEdGrCzAbHJA+NOuoKVIt3diFB
	3GRN484bX7Mqqj/IygsSbFXWRtpXPpz31lnf86YfZD+wnNYmAgSOqOeCmN4deVMGajcilSVqKIo
	YMUS26cIuL/oqZsrYaI/z1RFkyYQmSY3dPo15K5EtOd7gBQnkGqePiP+TQHiKZUySbLLZXN22nS
	YAPxtTMZOv6AYMUZlogzmRIHhwqFFx4NuTDRKGZRctay7GnjzBigDchuKY3uKrdJ5GDoHDxGlpt
	2o2U4mnRP8+gJ3tUKdEA5Jup1am8++/6ol+hddUR8U+0nutWr2q8/S7c6MXZ
X-Received: by 2002:a17:90b:5110:b0:3bc:97c0:c3b4 with SMTP id 98e67ed59e1d1-3bc97c0c8c0mr11307159a91.21.1798810282904;
        Fri, 01 Jan 2027 05:31:22 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm16073957a91.16.2027.01.01.05.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:31:22 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH 2/5] mm: kmemleak: do not block the scan thread on scan_mutex
Date: Fri,  1 Jan 2027 13:31:16 +0000
Message-ID: <20270101133116.749214-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222161059.2390225-3-catalin.marinas@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com> <20261222161059.2390225-3-catalin.marinas@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: hsk7py7phst4esz6jxo8st8t6c94jffk
X-Rspam-User:
X-Rspamd-Queue-Id: 1913DC0008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798810283-972076
X-HE-Meta: U2FsdGVkX18lS5PBPAyr4UpUTHzc+hIMZQh1KjBgjrrKi7mqktpMt8m0vDM5nZdd6bu9Oj2H9x/YMVYzjBly27in7zA33r1Q4MQBgCpC1aAoX3fUWBA3WBcJ6DXX3E+fR/7HTBOu1ftD8SFSzrkcqR/Grijw82dfTSAJlH2+p2amYKiqV8ViCblAVRAbO8MRpDAlXCNzEmcdeInRlH0UbeDKAMQjrziD6tqlTpOefpDwfWKcHym52/TOAq+yyeYxLDh7ZeBB4cJPl1gGZFCfDcd4FlTGXOGxTz7hLm6YSGFQWsG/akZSn8SN4CuGdBbRypPQ0MvoICzaGWuSzQOznYBwCpqKnPWW58dmq/sTgDweRsIG1G6LqGQO2j7z7zNl/+tEkkISlMhslF0en8o2X4J8bYmcEpAS4pGOsAOahCn1ur/42MvVztz1YUjXH0ErS9Rxv6+gak4e2PQKcCxvtf+N/a48LqVP5NIQ6VjFGPFJ6baB4joFWuqO2tpH37pec96LupoIFzb+9GlhfWFgElxBGsJ8zmrY7FQKixPyMgP/BY+DigtpU9cHDPPtUApIDeEP/FOVevlCUH71AjVzVRH/m7Hb3Nle6N4kt6T/fQYM9NMKrsy5fN+IbAyN1aphi1QN+NkZ+61+yZP0o0lC7RDVA4j6trudu4VHvUYMs4X8Ds0k/hPVlN315VIH6FF8nX4yOK8qjsSnic/6yV37VeECUaBBEJ/+M1MYifa9kfZbhfQbO1h5TizJ20WgSg8ho8zq3TfXCmvLThZef6gg5Xs4zMvBMkkYgu0uXWbD4MR7dCkLjCBN3IWCYQPRDLu+bXb28xKBUpVUUJ9QK1AtQ/P1NacayrtMf9CFugBVJr8RkRKrKqC2FNLCmbpYWEoa6glHCpIXOkN/HZeZCRLblcbI/cFrPZ+DF+QPMh1BE7mkQmlpHNfJ/UwA3OQNCE94028uWr0F3ymno1WP7DI
 pkbhcgy0
 F6PxC7QtVX3B11w/ZsmrZmVhjQGdzc09Y4rbbl0uVCMIU5YKmWQkyemg7XeyzAOmostY8pLVNdOqfgYviMgZO/pI5ZQIdGMkdWlkFDvv1Wyi2mqmpf3Z3tPXIDTCGlq2hi5p17l6BmlCDMAoCEGzBRwwGNcyuFv3LBK7iEaDbM2iYUucZtFOGwm4YWl90OaBAXlBi0y/jS4WcvGtIntblNg6a5M5GdGYRW+K8oXqvWEflqVm7NmyiVrwLhkWfXHen+7K9UWWrUJFKc2G9mOg+2dNnAkG37cm7HjDwlkxtv//aU631bpT1JxPaeRpxL1i65NLk4vSqwV6ITExXH/DnMTNnSWDDp4OGMmMPt7vmwv1nGeaVT8UE25MoLoMO50qP03/GIWG34ch4OOppVTxvrdhWR3/6tjCOcN383KSoUAmcwK6WVuG7K4rM/1/E1T6oDbG5ON8AHMS0fKf2mrBRO8LeMGCclFn+KGyFAxYbuSnc6NuP9Mt6Rc1LbOhrwvTmhSMtekgG3sKSM8vHOm4MjqDQaKLhkybllEhN9MjDd+1Hu/x9OnW8nooJeGA/urxh/04TkMU6h6SdNUm/uzhHFu9XGfjRPQ4Ei1UJda6r2XRDzNntrJ1cYoRc/Lokpu5hswJ5jE0nmxjwXVXxa2Bx2Z9K/a7R0JAhM4BZ4OEwJgUXsKUFZ99XTeCjH5UfbYDqMHzofVDowUcLG7dkvRsx4AfzNF1N0BEsVWzFFU7N/qPEdXLWBAROToKoxMZ86bALwCEsPENkxhbWXmKj+ffegl659t6M7xAAXsO5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 04:10:53PM +0000, Catalin Marinas wrote:
> Writing "scan=off" or "scan=N" stops the scan thread while holding
> scan_mutex. If the scan thread has passed its stop check and waits on
> that mutex, kthread_stop() never returns and both tasks hang.

Reproduced and fixed. Tested on arm64 QEMU with KASAN_SW_TAGS and
lockdep, on the mm-new commits, before (7fb4c4ab7631) and after
(ea31b177dffb).

A manual scan takes 5 to 6 s here. With "scan=1" set, I start "echo
scan" and, 0.3 s later, "echo scan=off":

  before  the scan=off writer was still blocked after 60 s, first round
  after   10 rounds, no hang

The change looks right to me. -EINTR just takes the loop back to
kthread_should_stop().

Not covered: the "scan=N" variant of the writer.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet

