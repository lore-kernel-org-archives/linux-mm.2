Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 699D2606A33E
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 15:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=leW4FJxA
Received: by kanga.kvack.org (Postfix)
	id 537836B05B2; Sat, 12 Dec 2026 10:55:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4E85E6B05B3; Sat, 12 Dec 2026 10:55:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3D8256B05B4; Sat, 12 Dec 2026 10:55:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id F13CD6B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:55:37 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 47CE2120A00
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 15:55:37 +0000 (UTC)
X-FDA: 85535781114.25.912D59B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 8C281140009
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 15:55:35 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=leW4FJxA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797090935;
	b=2lZdSJdi5jHHq0JgGVO8zplDjwpYCE6EdAWflwNekQlUYtXIB27cFdy/IRKMuwQbhwi/2M
	w7jiMu3FOyGRbrGNmRUtPlFrMJVGMLh6NDCNe8bKdcs/LdIFJlbof0aIz85cRZIUAus/nZ
	G6SireMaacrjcwaMb4SyuJn/nhHRUvc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797090935;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cWrOedT4XvE+4CIttsB+9yfZwNyUv3s7Iqq7khqY3kg=;
	b=E/G1/fJlnFQ1vbM6g7LczBSdazKGOS7by6AqiXgmVtHvllMMH3iippYVE9MN7fxo1500AP
	4gBEWOww/lqUFRQdyhbyBOC8QOJ9T7rFvP6PANuzV8riyAhbpe/PHlWFTzOQR/Pn6zdfAG
	kiUMhElX9icd13LpHjsY6yCodmbFq24=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=leW4FJxA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AA4F9605EF;
	Sat, 12 Dec 2026 15:55:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E88951F00936;
	Sat, 12 Dec 2026 15:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797090934;
	bh=cWrOedT4XvE+4CIttsB+9yfZwNyUv3s7Iqq7khqY3kg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=leW4FJxAlqfbJqzD9xuABBYbuDQEcHOFdvfnfai4e4N6soaOONyGuFkEhQi+KJubH
	 QZzNa5idXEspjtu1/xnE8/XJyACL8GcAQqKUmSpNKCnX9psNR7cItgfHFog8SL+Rqq
	 ltfvVBJrMaxzrrcpiBqG1ptExLMztVEp5BBOH59YE+MrgC8iFZkLlgoEKZwwlC1xuO
	 zvmhbEH+BjDF55wKEzWW0k8YEAZtapo5/46zVSQeXCViWgzKngtvbM14J5cAptEheN
	 RDFH8ol/Eft4IL6K9zzrL8deB6Wjw5lLAFjgZE1S9TETVFaZPsQzNFpniZljLs4I3T
	 SLXlwSfymf2bQ==
Message-ID: <fdfc40cc-236b-480c-83bd-6696e7447e58@kernel.org>
Date: Sat, 12 Dec 2026 16:55:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 1/5] mm/madvise: add MADV_UNFREE to keep what is left
 after MADV_FREE
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, ljs@kernel.org,
 akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org,
 kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de,
 hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev,
 shakeel.butt@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-arch@vger.kernel.org, cgroups@vger.kernel.org, jstultz@google.com,
 minchan@kernel.org, raging@google.com, ishitatsuyuki@google.com
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-2-liam@infradead.org>
 <11f63899-4729-43ee-b0c6-d6eeb605a1fa@kernel.org>
 <m3dcg36gq3dlnehkypdng66znrxkvqmtgy54ofwdjiemn4wvzc@uxqsptkwnb6l>
 <839efdca-ba0f-42de-8256-231e682c4a23@kernel.org>
 <xqkqu3f5bmi3y22qmeoa3skp276qume5xv2tyjgtf6idoii5fe@ygzofdf7f4uz>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <xqkqu3f5bmi3y22qmeoa3skp276qume5xv2tyjgtf6idoii5fe@ygzofdf7f4uz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ac8irp6tngnc4n8jjf39sj544ydwibjz
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8C281140009
X-Rspamd-Server: rspam07
X-HE-Tag: 1797090935-276994
X-HE-Meta: U2FsdGVkX19WQL7koVuOgbRdr+SsXzRd7GT6r607Wl8kBaF9yXi6lP8I392ZhcJIiYHhim4fy6I1Yus+I85RDe1JBGzsEUm/g5OnJj7w/oLVHgT5ysO53csNLvOHJYwiNtI4m1T8Dm0dQ3KTtezG5DIFCNXFjw5Bh6iylH7XxieEN7d9cs5VQTahU6xCkFF/hVuZ7aDdEFdFjKpUTZsim4GxtTOCucMQiMdB3bZDExzvtZN40HCmcnVlyPhlD1VI4Wtu2Bca9skPz6ur/PjPe+u3FpAx7ER+e3bLLhTu7K2U/X9Cn2pigBRYQdqBB7VnVVqcVqgbViF8U6cqn2u4UXYJLa4VwMP/XVo4TozYgq/2SidK75dBuyezH3/LS0WKY5sIjEm2xcoGB9gmqsl7Ip49W48p/7YRqUS8Yk1s8t3PdAXA2bvrBpqF3GnRPUC0VyF6J/TJXhOWjddkbN5GOsJZ0RuZfhhnoQnmdGUSRERKDQmzynCGk3x86H8Kb/HwQSKHPEuLiI0a3FGumNLTXUKeHhWeQz9rgV6IsFoKju/r/1g+D1ncOKLSDQZYYzd1OIRLva1e4t88+1fJBx6Xhv7eZ+0hEgNo8Woi7AzW+mG1nsAzdk5p8CZGjWqY1swctlKqu7VTMnI8tJLFuqKt2MD7HS42gvlaPfLuTjbrg7d96PL/P8cda32CQhyg7pzYfL20Hi+TcaKGg5cgjPzRP59SqHpFiUY9qUWBVEQTQwlRRkWQcOWq2/nH9LCBkYmc0P6nwOY74FvmG0hByxypwKPZTw/vG1wIEW2UBEnuJMK0VqMfqK9X2vkIQOSxhka0Gz/Ph+IbOj/WtEOIPgePC01fsAup2XglOcTf7/jiZ+hkTaILWPB9y8/4x3ECYfuP0OS8J3ttIRD/tmTUh70cv28DH8uX0lrATHq/HzQ5eY3siKrvMv6dyJkHSFnT0QTulH7C2KuQ/b9naX59u+G
 kD+GBm3q
 MOQCDoxsSBNO2Ql7DAMs4NODjXVnaZOd+UyLgrEFw8IGovvQKAio7MjLcaUyOgw4fkahpIGGObf4+Mt/GHvBov3P10CSYDih7f2cG6KsPz0Z/LLpZQHLIHBhEdmSnQlvIkQi9ahGwxgm8hPMsW+p2L6g/F9ALwHDHqoc7PV6k3HqOvZGEYDbn1XQLJpwihiBr1Em7uWldc5HJyqdZ6ySswJ2qoe/XZ+JZ7iNA99Lg5LDm7KkMsfwknvpiLt803psc6Vke4X0iDGb/lPsw+yCCAxz7j4I2kkRm4Lcw1o4IJCP1TCLju0tzNpZstxotjS55S8uVYUKYF2R0sI/0HpDdzmCPAcOZy9ACUutiOFbrMf2GqNzPQU58jlWw86mdyKjJ+7RGlCf823zxTH1OaswMFkeMh7fjcugq7rWZ7XtGUtX4/P++8LZL7QndDr3DUEfHaRtqhnVJsoxdtKa5PqvK83wvwYNVBb+TWqD3xXkN47Ptfun5FAGJQQFyapwR7+Nkf6ROUSupPrBYj/LNKWoIcig/Aw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 21:10, Liam R. Howlett (Google) wrote:
> On 26/12/10 05:58PM, David Hildenbrand (Arm) wrote:
>> On 12/10/26 15:38, Liam R. Howlett (Google) wrote:
>>>
>>> It is, sometimes, but not with threads.  As ASCII tables are awesome, I
>>> will now use one.
>>>
>>>                                pte dirty   folio dirty   folio dirty
>>>                                                           + patch 5
>>>     64K                              922           683           490
>>>     1M                              2902          6493          4089
>>>     16M                            38996        102127         62346
>>>     64K, 3 other threads           10303          1377          1003
>>>     1M,  3 other threads           12191         11341          7440
>>>     16M, 3 other threads           65322        139170         87777
>>>
>>>
>>>
>>> The pte is cheaper for a large buffer in a single threaded task, but it
>>> costs a TLB flush on the next MADV_FREE. 
>>
>> You'd assume that if you unfree that you actually want to use it and write to it? :)
> 
> I guess if you want to use it instead of make better numbers for ASCII
> tables.. ;)

;)

-- 
Cheers,

David

