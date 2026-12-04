Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39DF4606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFUkjwPF
Received: by kanga.kvack.org (Postfix)
	id 5FB736B05B1; Fri,  4 Dec 2026 05:52:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5ABB76B05B2; Fri,  4 Dec 2026 05:52:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 49A7D6B05BE; Fri,  4 Dec 2026 05:52:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 261506B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:52:40 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B4B7C1A02DA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:52:39 +0000 (UTC)
X-FDA: 85505987238.18.3CDEB83
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id EA5F4140006
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:52:37 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QFUkjwPF;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796381558;
	b=24OWkSoXokWNADA1JA5Uy8hRogVDXdPVE/jrLlSSr9goWjTJGbt0h34x/bXexy5rVQ+Qs0
	YeaU2f8PI15ODUD8U5GXjf0AAWXDxFw5JDEQiOQM3deYcIC+GLp5eprUReAq2+muAgNhNF
	YYYD98W6snFrgy3Z7XCGcNRpZhQpNUM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796381558;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mvtC2R7OlgDwWS2OUVrwwSm9DQk1nARl9QSsRKx/qBQ=;
	b=mg1oMb0js5azbrCqaWtcxZXKbt36McZM1nlolqwL7XbfEUo0IxglMWlBZV9Foh4/HWLq7K
	WVrdt0LrL2bk2YR80BvZkusUFLierEvrm5Ba1FvfLvq9SIjwPaXA+i+Dp+K97dJIg2TMpB
	gGkcKpDc19hsqczlcylKNSkZqVbD968=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QFUkjwPF;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2782A40915;
	Fri,  4 Dec 2026 10:52:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA6861F000CE;
	Fri,  4 Dec 2026 10:52:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796381557;
	bh=mvtC2R7OlgDwWS2OUVrwwSm9DQk1nARl9QSsRKx/qBQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QFUkjwPFvUL/+s3Er2U+EucRZmSz2JxulH9fMlJa2P6YeGBPXeXYcuotJSu9uVHox
	 X0ML3N6m7kVpL3POAqV5+U9WjHEW1K5mUu26YNxkm8cAxJ4cme0hWq2kTE9g1I6coa
	 vRo3AhQpLLZ8F60o/ZvkT05S1NsWojj0HiJXVp1m+2fxR1UkmfpU0JM7H8GgExsjwy
	 RnCjtGjoOHfshRupq6JsFq5xLv1MI5zvyIQHIXr1lLygQcoxGfGuyKIRte9e5HrRdq
	 YUQm4cjlncWN5+7zJI6cFc1guZJDB5p+TB8iGVb4wakQaUFQpTFqXklQE2BTE2FwpU
	 FHekDT1haRuHg==
Message-ID: <ae9de9d6-7885-446c-b674-71ed87776830@kernel.org>
Date: Fri, 4 Dec 2026 11:52:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
To: Barry Song <baohua@kernel.org>, Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, hughd@google.com,
 baolin.wang@linux.alibaba.com, hannes@cmpxchg.org, yosry@kernel.org,
 nphamcs@gmail.com, chengming.zhou@linux.dev, chrisl@kernel.org,
 kasong@tencent.com, shikemeng@huaweicloud.com, baoquan.he@linux.dev,
 youngjun.park@lge.com, alex@ghiti.fr, linux-mm@kvack.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, rkeilty@meta.com,
 atish.patra@linux.dev, dgreid@meta.com
References: <20261203180253.2129141-1-usama.arif@linux.dev>
 <20261203120318.93fa59f7c29f7a030338df8f@linux-foundation.org>
 <ec0854ea-944e-4848-add9-061f60f5dc6b@linux.dev>
 <CAGsJ_4xT57UEuQbU3An9hWe+xvgQyBUOh7--OF-WjUuY52i88g@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAGsJ_4xT57UEuQbU3An9hWe+xvgQyBUOh7--OF-WjUuY52i88g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: EA5F4140006
X-Rspamd-Server: rspam03
X-Stat-Signature: yyhjbhfyusp4djp58mxfqqa5inzoii17
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796381557-434552
X-HE-Meta: U2FsdGVkX1/hIHZT06qYWwpIz8uFep2uRdTkA0Dw3lqyu7Q/5gY2pMLeXageYIVOQqbJM3cDMF9SR7DQTvhy1Lag+fwOLbTuTwJ0KmOnD6kMn3r3EM25pXLflfbLJBpTISY3B8R/ry0rNbhhcpGP/MircSbfwA71319MPIGDdSvyBxFnbBF33325mDmabVVYoioT5Zu1q0zgpUrkitR3V/4NQM2o0c4hh+p7p5ofFUv0LqQffmdo3lzAfFLFjvwO263gWUU9cnhJwlyzJPD+zqICrA0endEqRo08pwFSh1Ajgo0SBSPh4IBBwdxWo9IuC+JR9rXI2p7fId60fBvt2bfdukYlorDqp56JtiM8nS6dcyV3oqKOK6+BdBcjWk1lU7iet/mDSMqZBlKMOFBPFh6wXJ4pqSxPXbYQRO1tfX+T0RtK7R3e5JVCOZyJEPlWoOxTNgZJNPXN5XWGSAvReEYdIScpQBtD0qpvasY/zcAI4Csi4zHjpv7ygC09NY5oolGYanAkZVOC0x6w9QXGEv8gdpWVRwYSitchtydadB44DGAGXnzw7U6iNDscHMId5aiLftJ3bw/ZNcrWTHGq0pV0LU57XZd/l1fk3sc+23p9jiJ5Q3086P/HL6UIzPaiDRJrTiHYIrDNfF0lrDoQfgXWH/mlyQr3dHRGYz/zov0O2hpO4SrmS3R62oWTaTDaAtPJjxja7To3AphMdDlrPrRCQv7GOw3pvpjNv9gd091xRsymPeALsAVtvP6Zz39SgCBA3I2giCmOepqZbzlHblB4aekUD2RZm71oo+u56eOokAJEu7ztumSPzsI37E8XvbP6qxAmajGcVYYuhD9omxaoe7hx2AX5lGnPPmMiGVA1CdBWpFEiFM242IQtjzU/wsaQc58LYe/44igTB1EQk0A+77ID5sHlVhreS7FwIoYCXg6YJM4rcK0yzy59oEX5d3V5Kg+u1kU6azGMyE8
 h3ezMn0z
 s9Hd88346dVbQMq6G/RaPiKp6U/1hPC+LkeAWd8RCcHv+0fe2VoyNMCYtaaexUgoO3rJ0DyI6LghtWFmUY3I90r9Bx9BulqYsjhQPRQ/wYaYHc6jPIBLOH+UR5xl8d7OwbY7Lg5Dcp6NxgD9BGnidSXhRNvpAziA9RU+wQpSF4yLD0q+uKDv2ZOvriAYoAVgnyq0J1a+e3tF+p9/OSQJ3Lj4lqgrQ7JzokFFVNMLPLBWLMS4GWZRIz3AaeypgtG3xR7p24l7WNHTcvPEGJRIZ0cEuEVouFO7iY/2bLSV5nIxddD6xFs2dYTZD1hwfZbH2heQJ0nVbq8fz8iLPlWHity4rfvz3Z86rttearVGIB0tsz96IHkNwSC5XHkvugvWYlib/ICBKjGSjBkFGqasf+cFPDMwn8u7hcoox5EkgnThaJhgAQvHjAXyIvjD3lHRrxxD0Qrox8qGROyBXa3mkY9RO5YxyIlO70CWjgJCkp5J+Q4WBHu1GL11UncGjHyjWsx1O
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 04:21, Barry Song wrote:
> On Fri, Dec 4, 2026 at 4:07 AM Usama Arif <usama.arif@linux.dev> wrote:
>>
>>
>>
>> On 03/12/2026 12:03, Andrew Morton wrote:
> [...]
> 
>>>
>>> So I'll add this as a squashable fix against Alexandre's "mm: bypass
>>> swap readahead for zswap" if that's OK.
>>
>>
>> Ah its not really a fix, it can go in separately.
> 
> I agree this is not a fix. It's essentially the same thing in two
> different modules.

I guess I'll route that through the mm-core tree then? @Andrew please drop it.

-- 
Cheers,

David

