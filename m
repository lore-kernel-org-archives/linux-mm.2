Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D723606A33D
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 07:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fFTLljph
Received: by kanga.kvack.org (Postfix)
	id 79C4F6B05B4; Tue,  1 Dec 2026 02:15:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 773106B05B5; Tue,  1 Dec 2026 02:15:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B0786B05B8; Tue,  1 Dec 2026 02:15:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4BDDF6B05B4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:15:48 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AD89340D7F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:15:47 +0000 (UTC)
X-FDA: 85494554334.06.F0E0B57
Received: from mta1.migadu.com (out-28.mta1.migadu.com [95.215.58.28])
	by imf13.hostedemail.com (Postfix) with ESMTP id 2412120008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:15:43 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fFTLljph;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.28 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796109346;
	b=hQLdB/X/tXLc9dFug1fBKyM/ljvXeptwgmwfoWSg8F2oDZcWNlrHbCaAJzRqD+CQfUfisE
	H5zX5fpkkL4SFI8f57gHquaGqJuhPUTR3BrDaScINSKLVdN5lCkvo146wWUS9yMZpe0bR/
	4MSeSBB75a2TYuOqSmLFByYM9Uog/Jc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796109346;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x8keu8x35l2agbEShdmi0RXcX2PMJv7yp7D5GzdiUK4=;
	b=c/VTqbNE7OLvqVsLkbcQi3o1e4AkmpyxPijZu7P5mGsKVz98yGyxbZ7i7dYw0VILjDfUTN
	wCZlVOX6S2zajuqXwreWwJZkqTYSOjferz7tlwQRmH946VRNtAJ/FVCORh5kgY/BEfBXrp
	H5IjYh0pQeJbeT6g2dZovmhGV77y/zU=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fFTLljph;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.28 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=MiUC6QQDd+bsJEP70mSCxK1GJE7ruFg4RnFUMNbIlfc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796109341; v=1; x=1796714141;
 b=fFTLljph1eYZmcN+R2/Qji2pMn7Jv2m0jvR3SCSVEruF5CW5qAJC0V6EW0PCKmPBOavumkrb
 +sTMUOZqA11f+iELS0N/9I6KmzxwsbUMbk6XhnEpTO95ocfcCN+/Vg9F14do6aNQavr7KP2P0kY
 CM5eiUPgQiOuM609SDUEDzco=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 46d7966dbecb82d0;
	Tue, 01 Dec 2026 07:15:39 +0000
X-Mizu-Trace-ID: 46d7966dbecb82d0
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: ndokutovich@gmail.com
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	liam@infradead.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	mhocko@suse.com,
	rppt@kernel.org,
	shuah@kernel.org,
	vbabka@kernel.org
Subject: Re: [PATCH v3 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Tue,  1 Dec 2026 15:15:30 +0800
Message-Id: <20261201071530.523346-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130173950.41003-4-ndokutovich@gmail.com>
References: <20261130173950.41003-4-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: a78uuou9n3khogfwieiiteuxkfnf7uwf
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2412120008
X-HE-Tag: 1796109343-748098
X-HE-Meta: U2FsdGVkX19NIPaqGIEZBvBDG4bqYmqjdEei8fmyOg5iu0XCoCePBKWFPSHPSh2AEqOqrbyjoqETsuTBljVeaXPnTpI0c4saTfIYD8gLkedub5wsFUM/E9jHz7STjxXLUGx2poRyyRTNmOxc+F8dMRhcFK3S9h1TN+q5eC9OBSke6354yZ06jQH1VW3dizx0zORJfLvr+6JLj3nQqEqbtzAHrlTZ4DMOiGzCJ6G46qSZuvLRQUgqZ2kuBEgzByUdy40A4BJAAb+e0btKNJ+EzfdaqSqzdN0NV299xuBfJwQRCv3ttma/r+BMTQOnu8PCYnAErWArYkmP3RkJB0sa9dMQGDRUAsZmer9SIkdXBcvkc6Iwrc5SjJByLcGpRZz9x5GsvrHkUnPXO42T+O8Y15OVO7Xq38hAYv2nwNZiyCz7iPgSKQuSvzkTbA++/AdelSI0SCkeDP/YPQpmYj3wjFii4oTwDD0Yu6yVK/ixK47Rnfax1o8FGwQ8TY+H5uHbOvLrHocZjFvaC/G48u4womibQwM5W+IC9iUrnqB5eiAnGAfXVgwON9GFxwW7qo5ryqZ+OMIgYivCxFM/472rH1VnLI3kd9pKNMZaUlp0BwUc662LTZsrcYTt/QgDoqkispw1BSqjg+Eh/hl4LBddXbJ++xhxj1SebtvLwBQiJGP2T1ybc2X7FZFcDqz0QELF1GCOs0E9JHgU3r6Ao7pkHWi0zyRd/2DYXXcLN5o6UEQ2eUddBsEJxXm0IZH6gA6wwe2b3dKGfM900NNMHsUyR83zHtb129+0o0vLZYzQx9uPOwJeze4MvXIHCHArznrpSfCgwD6m5rxc0ATCEXAz4ErG7ba9k4F44+ELyUhgqh1Ri1j0Zgi4oqM0mKgFelWl66hVZYtqpPmEG2cIhfyjFNcpYI7GUnJ9Y96L9H4AvXKjIkuUrqfO3dmG1PWQSV5DI536CBFI6EW1IG7NA1E
 iGCU7bxP
 eFfX0JPjrVlYPAo4oKaxr0ZZRf2GWpKKKhsdU/PMg6meBysw/i7KKbPmQGsgz5OfyptGhUkW+ZSPZQnwL6ym5DX7L/jKJDzrvVosmmXcQUweozeogRfIUHre/ZOehyQLzYzELM3CqHRSLRRvFtX0qLpx3hdnPkPoTse9MkXYNKYKdMV0/vTT6OOsElj/aTdA07uDX2+UO39rVNFOgs8kAHjF3KU00WS5kebvVu+XG2FkDyJrS6DCKkcFjwBE6zJiM8CD2uw7FiAxRdNOAJSrdpogfp7jVWQadF91L54xPX2I56dJt1FEl5bAVAMM+KniN7V/dP59oG21P/CrbIoGyzd6KUBboOBUY0FdGfuIdypb09PZNsvsnetMP7QNTu/bDxNUeFcDxN0TdfxrZSRg5FwvLdo4NIXQruV3BZxbW0j6daiQvJa+ltDehe05CVLYE5gPHzyWE9TRj1NTeEhaTEvRZF2QuPihNw2BK/AchTUHfqRQKEuR5N6EkgzujYnPMIxP/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> test_prot_none() stores a unique value in every page of a PROT_NONE mapping
> through /proc/self/mem, which is a forced write.  With the default
> CONFIG_PROC_MEM_FORCE_PTRACE the kernel denies it, so the test reports
> 
>     not ok 5 ptrace write failed
> 
> instead of skipping.  Check the permission at the start of the test and
> skip when it is denied.
> 
> Commit a3907a3169d0 ("selftests/mm: specify requirement for
> PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
> mm/config, which applies once that fragment is merged into the kernel
> configuration; this skip additionally keeps an installed binary from
> failing on a kernel that was not built that way.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  tools/testing/selftests/mm/ksm_functional_tests.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
> index 31c06c72203f..ffb25b250d2f 100644
> --- a/tools/testing/selftests/mm/ksm_functional_tests.c
> +++ b/tools/testing/selftests/mm/ksm_functional_tests.c
> @@ -629,6 +629,11 @@ static void test_prot_none(void)
>  
>  	ksft_print_msg("[RUN] %s\n", __func__);
>  
> +	if (!proc_mem_force_write_allowed()) {
> +		ksft_test_result_skip("FOLL_FORCE write probe returned EIO\n");
> +		return;
> +	}
> +

How about "FOLL_FORCE write denied (check CONFIG_PROC_MEM_ALWAYS_FORCE)" to give a clearer hint?

>  	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
>  	if (map == MAP_FAILED)
>  		goto unmap;
> -- 
> 2.43.0
> 

