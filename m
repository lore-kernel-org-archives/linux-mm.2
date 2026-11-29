Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A11F0606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 00:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SzvUrSbm
Received: by kanga.kvack.org (Postfix)
	id 5AD766B05B0; Sat, 28 Nov 2026 19:37:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 584C66B05B1; Sat, 28 Nov 2026 19:37:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 49BE86B05B2; Sat, 28 Nov 2026 19:37:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 25ECA6B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:37:43 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A056C1607B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:37:42 +0000 (UTC)
X-FDA: 85486293564.13.97813A5
Received: from mta0.migadu.com (out-83.mta0.migadu.com [91.218.175.83])
	by imf21.hostedemail.com (Postfix) with ESMTP id 768611C0004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:37:39 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=SzvUrSbm;
	spf=pass (imf21.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.83 as permitted sender) smtp.mailfrom=enze.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795912660;
	b=afZj8YxgIVnkSYzJWQVKj+Lw/InTdqQsX23CQKe5jAASCNWyjuGMHyX1AJOBwkwwIGhMRo
	lAhxmfjeLanen6bLz200Zorz/ISSj0/+/JZy5/rfyR8Qj7cCTG0u+fS5sYdofZEkPNA2Re
	G5+KWr20JnREM+EzKpd8vwUUXDi2wQM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795912660;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VTZaSCXTKO3ZMoWDALzX93TvcVtzsPKpr+Q4Togq9uQ=;
	b=xXekkTVIkBaar+0Rbc3P0MYaHOlZf8S4kmVFOjKndm/+od1PU9bYHETWDGva91tdshc/+f
	dvB58UPbtTgjTh2Lw9wUtFsMc8ZU79IJ5eY0J4PVG5A1zQSPYkiTLY0s6jw0p3LLRQlhG7
	ugnXIyzTMkIOl517epCr6PGUci/84zQ=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=SzvUrSbm;
	spf=pass (imf21.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.83 as permitted sender) smtp.mailfrom=enze.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ZnvMCjD7z/AlG5rzFN+RIRAp9UvTt1lSsuqYQKKGF/4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795912658; v=1; x=1796517458;
 b=SzvUrSbmYybbl8H09//0B/xa8EjWEzGaj69Eb7CpPMRy423H2GP9+NI4MzsFxQTYY5PimJf0
 7dPvPD2Oh5pxPv9BsR7zpyD0hBcZ0cBxlML4Sg/9hacKsJiX/bOBBY8CLG2feAMhCHdM14FE4xF
 vDzIo2ykBiU+ZL2zqedxRI5s=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id bb599ccb995cb1ca;
	Sun, 29 Nov 2026 00:37:38 +0000
X-Mizu-Trace-ID: bb599ccb995cb1ca
X-Migadu-Flow: FLOW_OUT
Message-ID: <dce12ca1-5582-4076-bccc-bd8a0bb9ea9c@linux.dev>
Date: Sun, 29 Nov 2026 08:37:32 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 2/2] mm/damon/Kconfig: clarify kunit scope of kunit
 configs
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Brendan Higgins <brendan.higgins@linux.dev>,
 David Gow <davidgow@davidgow.net>, damon@lists.linux.dev,
 kunit-dev@googlegroups.com, linux-kselftest@vger.kernel.org,
 linux-mm@kvack.org
References: <20261128230153.590355-1-sj@kernel.org>
 <20261128230153.590355-3-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261128230153.590355-3-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 768611C0004
X-Stat-Signature: 9ypcphowiqyfx5i3ijcmucrrfwaoei9m
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795912659-443720
X-HE-Meta: U2FsdGVkX197xlvBiXahpjkZ4vc5bVYLDGTRttPysCYdX28atXRT8YZxMibLeJCMqnCs528Or033AmTiC2ZnW25kwAv+GsybOezI60d9a6zSqzlPno71JJ5l4xSJpB1N/ltcZvQNa1PsJdKNksWe7ZCQgUla6R15AHvCb6zlwpPjgwK3dTG9bEr/dmUgqIwoTRnaUp7JPAiceX42JifjAbtb8EUyU/jaMdRrL2fQKtJoQe7R9/ISwvtacwNQRsEj5U28i/xki9n1fKiyRy30Ad2u8Zn1a/loLCGbAsQq2YuxDZqSKnizySruXrFlKdCHebYFvNZ1lAdjKyztVZyXufHtJmU/ZVfPNq40PYzfXCSVp8ldF+KcZqPqtdtOK5R6apPa0PUm+4hPyuZAE5LQMjj/t6pQRgVI06bO8Bq2CiLz1c1+8kqYgnxpccM7tBQ4gm2SKx/0urG6tc2LizuOrljdcujnWLf8VeDSG/eAZxnOaCMKeGPbo4VZJwkpwMQKvNbzgNB7J1cGK6Ek0vNjy4dRk11a20sEP9/hAxh6jjpodHfbUQ1ReQUrLOhU/HbNVxNNJJ4rRUdkUq3ZFUQ98ZPb/wbzVigcrqRrzl9aPhOqf/ZbzgJB9x7Q3xfvHerWIwH8hOJ2/BcWLlA/Nl1BV0r/4KkdIjEF6PmRJ3lpoabbdby+WaYnNjLhZWgT+ZlgBbC0tmhsBrKoXdUO+x4csDUoWjuwUvzB8Iv52IyKjRiU86CeEoB9rU6IVygQklXSzOKp9+OjQPw7Vs2DfdS2aFy/4rBxnyq26LU4lRAhHCYifZqZ114IWAauRXtqsxxIhdUeY9wR0xPJnp8dNb7DPOmhIvi1h80A37y1w3g6YuVXslIrRYLNhYkwVzZpu1w1zXvq3XTLaqIr1P2DlWIK2HLaC3zfLDJSGnUmJiY1zEX7F3NqkLugiRzz94aMBUUKYpfF5uv9el6kmSIbrcf
 Yaje8NDf
 CktD6Cf5uiGuW9ypBEBUmWi1inFqefYbzshPzvc2qJU0CdsiNDbxaQDYSfiuOqDztjuWBLQ/3coNNrNG8OKiFB/xIIsZADdB1TVmFWl1yYDjmCn7L9+7l01KD3kphHYMg1PkB+4yIediMrFRUKKJCQHXvIwp6dQbLK2SbBWOrIMrrUkHrlsaz9BHMdV36g2vAC0Tdxt/NvtUe8Vveyh3DXCdgb1CaaHs/Jz3eNnolQasR4akm/P7J5KRTO7tRPxL3kUHJNXfc9HUdu2H1psq7D8+oxVlHimW+JzrjIHm5uOaSbnTKFWIXCnf9ghl6To2ETLm3uSQa/OyWuZjQG5iRtWY1dUsZwP63D9uRqBVZ2ij2ssKq0p+xm7/yFBtYF80ZYc5AMd6Kogy1i/xPrj2ju+nEVDpc0E9vC+D4Q+mXoFwVBX1xWijYR+W1W8/al8gOR10sdoL9W+bdvBI+wHzx+NZjyJoTiM4X9Fg8Vi7/36ofvTU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On 2026/11/29 07:01, SJ Park wrote:
>  config DAMON_KUNIT_TEST
> -	bool "Test for damon" if !KUNIT_ALL_TESTS
> +	bool "Kunit tests for DAMON core" if !KUNIT_ALL_TESTS
            ^^^^^^^^

Just one nit, "Kunit" should be "KUnit" -- the other three prompts in
the same patch use "KUnit".

Other than that, LGTM.

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

