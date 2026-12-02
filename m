Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B8A4606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 03:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=FLnHoBF5
Received: by kanga.kvack.org (Postfix)
	id 9640F6B05FD; Tue,  1 Dec 2026 22:10:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 914C46B0631; Tue,  1 Dec 2026 22:10:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 851666B0632; Tue,  1 Dec 2026 22:10:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5BE366B05FD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 22:10:01 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4F5BE80190
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:09:59 +0000 (UTC)
X-FDA: 85497563718.07.073D84B
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	by imf17.hostedemail.com (Postfix) with ESMTP id 3F66440008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:09:55 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=uniontech.com header.s=onoh2408 header.b=FLnHoBF5;
	dmarc=pass (policy=none) header.from=uniontech.com;
	spf=pass (imf17.hostedemail.com: domain of zhaozhengzhuo@uniontech.com designates 54.204.34.130 as permitted sender) smtp.mailfrom=zhaozhengzhuo@uniontech.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796180997;
	b=EwCoR9oZMMI5E6CvTWqpCBuTcj3iiPAXBDwR9KCCudJYsVq4BTMNnJ0SlzjIjuncy5VLm7
	BBAWe5ubHkz7d9GcAw5+YnS7r8N6ec99/IwH35sI4JuiBS0uZRXSy7WXL05cZG7nCxj88K
	qpk0NEayi6kYIWVYPbK+vyy/6hOrfuI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796180997;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jnLcJhS5bFs3/44M+rYh5pZjVebz4A7uf55A8WDrYNs=;
	b=QAbIVm5wmoFXX7Lp7TxmIosVCei+bjfPFlHMPTgQGC+XJk2p+jZFSsZPAirXWJw7LjDypH
	mV0nvUfLZiofmhPpJPiNzn5/bqb6LH0OdTiWG4pfVuYAG2DPMUXOG+vvKCIwMM6DHtuoWI
	JSYdjoBiLKXRF9JcgE0RFhFijuDOEmA=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=uniontech.com header.s=onoh2408 header.b=FLnHoBF5;
	dmarc=pass (policy=none) header.from=uniontech.com;
	spf=pass (imf17.hostedemail.com: domain of zhaozhengzhuo@uniontech.com designates 54.204.34.130 as permitted sender) smtp.mailfrom=zhaozhengzhuo@uniontech.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796180992;
	bh=jnLcJhS5bFs3/44M+rYh5pZjVebz4A7uf55A8WDrYNs=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=FLnHoBF5BmNepFn2EmyFKKHGig4VlXjMd2JOtTPV4O95EUq22A4guxim+s3LY5vVB
	 pru7QopCXRWpJhgDFtPfnrb88fO2opVMuqI/mLZ3RVm8GEton2g092tiAMVqHYFvx1
	 AUbAuIf1ucwOEpCEbIInKJT6AfTJD8sQJb7QDq7c=
X-QQ-mid: zesmtpsz2t1796180988t5d8f1ce2
X-QQ-Originating-IP: ytWjnMIPKcRN5tgUJ84qGaxgmfwSe4nrcO+p5asLbkw=
Received: from PECI3347 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 11:09:41 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1973422427614697733
From: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
To: Kairui Song <kasong@tencent.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Subject: Re: [PATCH v7 00/19] mm/mglru: frequency guided promotion (MGLRU-FG) and flag cleanup
Date: Wed,  2 Dec 2026 11:09:38 +0800
Message-ID: <5A5BEF2ECBBDB02B+20261202030941.4140302-1-zhaozhengzhuo@uniontech.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: Mee1Vp/QiDAW6WPEj0MHoRrkrvDMjd9oOPjwxyLsPrVUjuk2nfOBnYmt
	kScTA4MkBlQAguz61drhhUfwbufEGcL9zA4BRECWp6KCAEI3CRlDFLQwHeJXqRkemAqqPiN
	J7qVOqxQ7Gz+If23QJTdSOPn9T99zbBFCLxEzp5p+VrTh/ufCEzW5dRyOcCFuyy2xOI1g5F
	yel3ic8g0QXyhUTRQCN+YxXkkmc0UdNy+sCGpqAzHs31EtNliKKT8TNj53oNwB54EFKjeZR
	7Q8bOUbLuHk3/WMhwbMfNRdLfWfK74ov4nGOd4oNUyWCkAPd9IetBBea+8egbQBk/ZT+UUZ
	8ZjJ7bg4GueDNwk9IrGOJUE+SivHi4g6II3aWhT6JtfRqD75xWLjW14D1xsKzkivqE+UWVv
	zc+g/gao7+UPsknzdpk4enBNHnXIHsg1m1U457kvCGxUA8Efq6VdXNk6Fg1fpdU2mjCGEnY
	Wdj2gXzaYgO6/nhvo7S2jryoCFj1c0FrwjCb2Ozosy84Nuc39UfyXPnJia/dXcgKP24GVe5
	8PR/Tx4YEp+2nD6qZqFofANoeVIPKmZ/Ytji9g5WHHpE3l85Jh1nY8TZHb8nO/fqARgEOv4
	443D63CgVrI7wWUpI50ljKCt6B3WCcnrikasCpsbui6fDE1UCaeaHxGymiHBgsn0SODbD98
	KMNZ7YsopVYTsqby8+oaNMxv654YKkWQq9gip36LELRWbF3dJvJ/aLIC+YtCuObc7yi4apS
	+nQZDX7HorGKyPozCqt2Oi1w+hvwRYRyANhizCYiJQF8azcXRHNBp6Q4FcObNKNdy48Gp2B
	cQkvZSP8oGgb+Ky0fjKGekZ7SDxx6I5QduSjVD3CdRKWClHJv9Z5G9hjizg/HKcTY/97pqd
	BvR5mRoyGbsPt56JASHVqVPACSszxQDC3+6XC1ImlQei92wBAzmJCk729fJ8WScLflYheOH
	zEMCDAk8a/k1miZVqucIMKGAcyxCCg0YkFKy1vPcu7PROVUsyZEiRY0Abz5gm+qTAtheQJU
	2vHGJgSevZ78nU3Ros/FsD7xcR+ypWh87SvsU17pqSPN6kYJcPx2n5RZxj7f4=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 3F66440008
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: fgnutkkycbkg57bfghb1eou3cprhtctz
X-HE-Tag: 1796180995-114270
X-HE-Meta: U2FsdGVkX1/YGgGrYOEFVjhKApzBiFoGh+JzHZRLJuV2mCau1BaifAa2aNB+lOiBvTvJvohJ+DioA3ZSsxSA8BQsFWpfp2FzDWE+Af33/Zg1WZbb1C3xMvYSM+OkFZtttI4hf69+LqYu/T1c5kvBcRIotRPNg1fI+ACLhpO9m0t5m1SBMPiX0nzIsNCM6+kHDh32LQLMgbI2wI0MRAZDkf02hE5B2mXCM3MhOgDe4NRw+gnUfSPdUiaFt/5xN9Ikty8WfOaKPtK3mm4lObpMnuBwFSaBe1cSVCHaEi1cgt9Y0LNdMJfm1oS9vygzjeUqkcmSNLCnWJVr22xLPABbfDMWjB6B25t2jcrsPSyRYtrvmepU5OyUzuGHCpEv318o9nkfCG3eHnb9UdQltgWWZx0+mMQJKmb+SMKWzal0D4D5GzxTmsS3k6TOMx00Uq+HMa7dI6h+Trx3RBLXNgPiR5PfqRIwxKRkp6hi8BqNiYSul70KYtje7q44FhLGFzGbewfMViB0PyJUXJ+5Eo9Adb+ZE1Vug/7A+W/XRT9XXYKepvItfLqdbodp8s6nPAnRyaT9QQhp/MXoqWr9RLdhSUfWP0EqN/FnWCzSnV3yBK3o1wwIs5GSYuQGjknLaJV9nNHdHfVRz65Wjjsux7QzFsWd/9LpRQD6FVoSzCRcCMMFqjwLZIICprugRBa8PD4vbX+iL3qLLj7tb56lhX9zhN7dkUiKSXl1DBLedUYas557GM3+Fg7WjqgFm8j4CMzobIftTB+mO7ztEp+TdsNFkOlmQzuYg7nWlr1ETVqUgB8yemikRHdJZIalDVRxO4WvDslOwM5QHc82SFYNsI9RIMFxCSyeK0zheEG2Gabzvw3SvGTwURL6ltr4ogn1/oPr4PLsvfnrP9DpL8U4TtZdm/wPXkIkyrmJ6puZzBy2zaBv5UsralbfF1wWIJj9lLgWEYizwfbADdTHMVoxxZe
 V+FTvZIo
 3EF97sWCbEHFuguPu/kt5c4i3EEDCOuJ7ZxMhtSg1EVssl/5KIiTwmdfmzQ3v6muv7jpHA5cX61gNqZChaGtvFqaJ2MGRxMfDItGIHd6toj3dkbtenJNdaQ1ONNPbHlZ1tABXHi9/PQ3HKL8HVgvRO3sVqj/0EX50N07yIjxYn79s368tvlY5X9JpnjekpmPbaTeo/OihzS0vf6YIC9GqeWXtJRBC9ut2RLSU1IjznQwrP3p2UhoWNl1j7MmBNzLn6o0Nf/5vOw6C+I0d5hDExSzjkuZO2F4NAPhulcF1GvBgFG7AbDYJl8bpBEAQBgx4vIXRrBOUxwSX1NW+J4qi2tWsE/4rvGm5XAcgz0GNNFOWJGRBlKzMGt7Z32dOkaEJ2OPZC/LSllzzS07+ngCxUz5mdub/G3f0qqc2RO3AYpInolmH5bTsPa1mhI/zCu/6L4r/EukDqx4RQ3S3xDwHcfMnZ4gtj5sc3h0upQ372bGG/k6K/YKwf7AgZ/YHrj2GTClo0uMrY/bzeKFWM0o3fdaaXNLGCjGUnKluP0GUjb1cq5lKN/3mgxqoeBbG5c3UK13r
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kairui,

Nit: the Tested-by name is missing a "g" -- it should be
"Zhao Zhengzhuo", not "Zhao Zhenzhuo". The human-readable form is fine,
and the email address is correct.

> Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>

The correct line is:

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>

If this is already in your tree, please fix it up when applying.

Thanks!
zhaozhengzhuo

