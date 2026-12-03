Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88DA3606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 02:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Lrxuxkff
Received: by kanga.kvack.org (Postfix)
	id 3C38D6B05B3; Wed,  2 Dec 2026 21:20:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 372476B05B4; Wed,  2 Dec 2026 21:20:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 262096B05B6; Wed,  2 Dec 2026 21:20:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F183A6B05B3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:20:16 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 793C840549
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:20:16 +0000 (UTC)
X-FDA: 85501067232.06.D4E2142
Received: from mta0.migadu.com (out-156.mta0.migadu.com [91.218.175.156])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7150A40006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:20:14 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Lrxuxkff;
	spf=pass (imf27.hostedemail.com: domain of dongtai.guo@linux.dev designates 91.218.175.156 as permitted sender) smtp.mailfrom=dongtai.guo@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796264414;
	b=pKv6142nVzvPG6xMGWnv66V++kgb3um39GqFnh8gwa4OUbMovkG8Os435slWInnXxHF3BF
	aM6KYSiRdNlLdVZW4qacex19/HrwOjJf64G6m4Rt/73U33xxpTRRG3PHPlXXO6WocUA7xS
	6IoEwc2OGJrtkpxCAju4oYaL8yG3qrY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796264414;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8pXI14Gc0eWGJNaRar5F3hdPGpQBvkm58CTIBMwDUQQ=;
	b=HErEL/RPYUdGWuq5ka1RMvEprA1bF9rW6ZOnPulyrBAGZvNVLsYHngWzuEdYZm9rMqRSJW
	6z1953uSZ0rNCCg3caqVToRMnxVIwluhlvcutPi+2FW3joZuPfE9kuvY6Wr19Jie56uPsl
	+BG0DGVsCjGMXPI+7HvT70uofQpaEPU=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Lrxuxkff;
	spf=pass (imf27.hostedemail.com: domain of dongtai.guo@linux.dev designates 91.218.175.156 as permitted sender) smtp.mailfrom=dongtai.guo@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=8pXI14Gc0eWGJNaRar5F3hdPGpQBvkm58CTIBMwDUQQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796264406; v=1; x=1796869206;
 b=LrxuxkffYkPpKTCd0T5U++0BCY/Y+lOV1KZuEtKF/M33xNsJYFnGlF0KzHBnW7ysSQxxZNPN
 7mwHe8tRfdkgLPpDiQRQaJkaFzMBWnXCz2+uW0f+3xZfSTdgQh+orUM9DuQ/sSbGv+K6fPBBoio
 /IWLqQU41H+SSHD8GvjS8zOg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d28ef897923103f2;
	Thu, 03 Dec 2026 02:20:04 +0000
X-Mizu-Trace-ID: d28ef897923103f2
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: rppt@kernel.org
Cc: pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	chenhuacai@kernel.org,
	ardb@kernel.org,
	shuah@kernel.org,
	ilias.apalodimas@linaro.org,
	akpm@linux-foundation.org,
	baoquan.he@linux.dev,
	ruirui.yang@linux.dev,
	guodongtai@kylinos.cn,
	kernel@xen0n.name,
	graf@amazon.com,
	liukexin@kylinos.cn,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-efi@vger.kernel.org
Subject: Re: [PATCH v6 4/8] kho: Add kho_disable()
Date: Wed,  2 Dec 2026 18:19:43 -0800
Message-ID: <20261203021944.11381-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <aux8MKSzObmqUBta@kernel.org>
References: <aux8MKSzObmqUBta@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: 84nbegikdcjdyed7jni9dau9fp48xy8j
X-Rspamd-Queue-Id: 7150A40006
X-HE-Tag: 1796264414-772438
X-HE-Meta: U2FsdGVkX19VS5SWU8KkOr71ob+wcyn+y6d9tJIV1ncda6XYn5ED7rlKNtcFzsk4VMAXkeyoe2AwMqFn1fnbc/QMEbLZ92STO/z0sW4RnD+KRvZ1XrI1mJ5LBfdFN93ELYegfqjD4Dh83dtAtLGO3mA1ffU7MMzjYmEzguz6Ir3wJH7X+zZzRKsCmOTnt45pArYLvvTUIitRcwk0XUdeKr2gjAU1UZmV5nMGQm0qnKXccUU2fEG/JQalT5tdffsSLLxQ7vzHe8tj5LSrhKEpcLfmkA/5l2BCIA1WxBNxLkSvs4fmBiNOL1k6pfPfSbIFfxhGaQAmsgNZDjS5MgqXcvwDzM+f03qmBe0fB2+IKGOPLyZOu3iH7kamQqVfMQcKnTjdtHnSWUb9xACnMyJxtMV9g56g/vxugotalPSHnc1v2CCwoVGH6kl+ksbpPwEYzozuaRqB+1Bt098tixLqxxilJAXj7Sx0KSlgTFoxO7FjwmQ01+3JqIGEBzeKlx+UjMDL33E4NQiHvCPWftDOrdnkBIdpTQX0u19bJPQwIP9/GF29yyutmVomx2BUxJkM7pqTyM6jZIbhsV7I0pyYXfex9jOItrAK7RfQbVhSNQhbfMUl8vkpLAdMneBFmXAf/mqdNFfWFBBxyJoTmS32HJ0Ctaa2oeIGMsDA0Hjl7quNbVQiSDwhsf15ASu2aGl1o0fxr5xgugvvdIeftKu2ZJMZnqsXu41Q+ehsj6BjAurnZxJIVvk10ivw9vLQhkPfXPZtY3qtKEsUXiRl9801p90IvS1gxZ1iIwY/1mJ5oXfLy6gKmB0czEOsFoh20LZiOjWXkCIcrLq7iCcgUcqOa1YVNX+OWL8WM1FhGPvLmeWbiW/kly2toaNV521Oqhm6Jwi4j+x8HOnSpRJSEhXUWiNnf6N/NcRfiEWsxhmDysLYAiPvjX6kj1fPvxVMH8QSuiwB4N7pMgSRTnwigUR
 nVLxBvhQ
 5nzCl0tTM3yw6gIJ2C00zy2j0PBwLrPpB6GYrYV2ssTxoYVb8+rPC1KUbPN8oziJ+wRi5S/MgbjwbtgyTQUGOGwq1Dvtb3LINVRUue3+lGs6bkGNIuqCHrX/yUydZ5qnvvQNgi4R0EFIxDh7ZINl3JBgUc8VswjC0E61KGhpccRcCeD00X0rQG+eIDNedofVTDJUHPKlXVBnmzNfF0RRcUc+h82xAnnxXzOekvmcjdlMf/uaPZMplIfClNV3WCiQ0wHQ4Ly+Ik31tzwc5wXkOTEpkqVeS1JHuaAhERBX2Mt7ARAEiMnZ06RraNy1MqjCqG7kNZ7frOMHEyhB3O/bh4ey1Bz18cEL9QJFslv5SilD5T5KgbdhsCZU6WZRlRPBSRR3O6EYG99OJjxs57PgflwGNDDTSdxRb7e0XpunsJzHuHSYM+lXmwgMSVUDlDc61vlkP2mUCNgkzW9pjaqIfBNbm5KY/SOhRDFKv9jqzolDdvGc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Sorry for the late reply.

On Thu, Nov 05, 2026 at 02:53:04PM +0200, Mike Rapoport wrote:
> The idea behind KHO and liveupdate is that the system uses kexec + KHO for
> reboots after the cold boot unless a new cold reboot is a must.
>
> Doing one yes, one no, breaks that assumption.
>
> I don't like a global kho_disable() API. It's ambiguous and fragile.

I see, thanks for explaining. I'd like to keep the design simple too,
so I will drop kho_disable() in v7.

The table is only missing if the cold-boot kernel did not install it.
For that case, kho_fill_kimage() on LoongArch would return -EOPNOTSUPP,
so kexec_file_load() fails at load time instead of KHO being turned off
at boot.

Thanks,
George

