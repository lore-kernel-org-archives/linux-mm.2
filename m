Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A37E606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 02:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=un+aE3zD
Received: by kanga.kvack.org (Postfix)
	id 1A6946B05B2; Thu, 10 Dec 2026 21:51:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1575F6B05B3; Thu, 10 Dec 2026 21:51:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 06CBF6B05B4; Thu, 10 Dec 2026 21:51:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D96D96B05B2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:51:34 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 537AF1408CB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:51:34 +0000 (UTC)
X-FDA: 85530176508.05.44570FD
Received: from mta1.migadu.com (out-209.mta1.migadu.com [95.215.58.209])
	by imf27.hostedemail.com (Postfix) with ESMTP id 37CA240006
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:51:30 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=un+aE3zD;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.209 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796957491;
	b=ebbDV1+Fw9IP8P43JdhEPCs7x9nvVAEabfVq+zgmlMgd+/upszfXrXFYCc7TCmes1C2e/V
	H6MbYlK+rIBSNBboVR/JeglEWfUX3ByYBWBWqGmi1/znu3XOobnolGisDqwv45CVCSoMVp
	1fTXSfwsSRr9qrfZcnXG6Y/xvUKHLJg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796957491;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vlaVMbfubQCOY6bi+Mth/TGjPGz7NhTiGCPSS7Xm5Ds=;
	b=mXWPREm1B20kR7CCLD4b+34emQlhXln8iy5Unx6Hihh1Swbeu+FWCnnL7UQ7A5StvwO/eB
	Otkeg2msqJJr2Jfybo8yWDtOY1wteNplQrSjQgKq/09y6MNFvWwpt2WtFvZd5pTMq/Fttj
	vUxdRsc2OwcQblsKX+OPrqXuN1nVfik=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=un+aE3zD;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.209 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ARYTCbCpNZNbXcuyYXTTM6fWyNYS6sMF7pQuC73LbHI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796957489; v=1; x=1797562289;
 b=un+aE3zD+Dp2yqnUeP34W0lgAMINjltaF17pbYVshzkvHpaMoTZOFLDaONAA7DloWZ8T/GOg
 /JixaO6WVEa48YZloiOR6+1EOIVNKBtYh031AaEz97jPlYzthcO6EKCKe9UU2AqTKNeOHdkaYdi
 EgBm9OeGehNKCL8u8MjjTVUI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ef9a4c48053a351b;
	Fri, 11 Dec 2026 02:51:29 +0000
X-Mizu-Trace-ID: ef9a4c48053a351b
X-Migadu-Flow: FLOW_OUT
Message-ID: <21eecec7-57b2-439b-ad18-e13dd9d79a24@linux.dev>
Date: Fri, 11 Dec 2026 10:51:23 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (macOS/Intel)
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>,
 stable@vger.kernel.org
References: <20261210083855.482119-1-hui.zhu@linux.dev>
 <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
Content-Language: en-US
From: Hui Zhu <hui.zhu@linux.dev>
In-Reply-To: <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Stat-Signature: rp5a3jsechem9nh1yzty8ss5csib6sw9
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 37CA240006
X-Rspamd-Server: rspam07
X-HE-Tag: 1796957490-797682
X-HE-Meta: U2FsdGVkX1/WsQRdZCQ7qlR8oBsEr2OqAfhuZrbi10CPFSydksysotIfgrVrUctxhXWYEoKpbe4bvXwfdtxJ3WzuFmSfOyNBBfPbelt6mA69w2sCYj3exbnAxVg8p4nXctLwbn+DaqZ6yn8XG6sf+sr6Fi4P2LqIqUW6Rml5pFar1EkEd4T/LaBLoS0WP2UoLQEIAqgYJkMvCFB+R3F2DlpN4uB5fujChfChqIC2pgKqqJYnIsv18ewN5YO/hqMYSdbdMRnu3PgOBzbqQNPkU5V5+fY+u82W8JbIo4CF4524hHsJJs0QswIpe9OhTn4+CIimbHb+S1nK23mNr6pLVTJAI5a8wuyKaoGmU21I0btRmAz8V0k2S5Y/0ciGnLXyuM0BiW+DtZRjzlnF94q9YHHwYOBrDJzuTRTrpWTrwv+pZCZfeWKrn+QRSWSYzOB6cJkyxrDir9M7ncQxtr+0magLHD+JMVFWWlCPjnbCd0ckaAGznydKH3Uieyr68DEs/bHfvI72YRsXjVzZFxL7GUPtXQk4ihHagDG7cPrEZcRED9RLOSPs4d8ZvOOfijTRu5ffnyr12MOKcN/3yNy/y9IYKad25mHpW/p76QuLrR4723dgwCSMG4CN76hKygFN3xptbbxADpoWONp9QVpef2GLVdwBPN+syeJ1sK7+AlAQsvOKdHt0C4fE/+pRk5XbTzwU6CocB3RSZxB83Uyv1iDX2JO1AEEuLx0TJcJ1gZtCd1VHm3D6tPLSOdkk8vNNlfdc/aTvpseff753aqs7yuNbw1JRgmBde1NrUANL8kiX16/ER94smKt2T/dHE2sqSVNfrKucHshUAIE4zBAjPgbc08EyfXDg3pJoAqbBZTeITX9sjZ36TCt1J7+Fx6TDcsU6VUChw8Jxce2g2EK2/ysnALZJZ7abvv0jPNb9GjMpYzMWMmDJoBaaHNXdc+o/x6QETbBKIj6gTpBTB8T
 ljKLq6Yi
 B55mxW3SvE+u6QXld/H0Fm75EeIfxho8XZflfGvR3PfQXO3Srw9JTHV/hXiJ5JX0Sol+sW6KI+0FOI1hdg99edc+sGXVMSjoHbC6PjO411ZHO27iRkKU9MLtVgFZFi+VkFTQhY6IRZ45/wVsACfUN6eSrs/wUsrsbR+YDzwHPHTpZiU6bl2S7GdzoiFmiEh6G0UUgwOnKat1ZmRTrjrZXRGx5TCr/3Hrkl+6MD4SqR3nJWF6Pwji9q+4ob48nZ69SzhI4Ct/Zj9ezFU2WxbdVivEL7IR1cPtCzXSzrPIaDVvm63FrAjKmBoSJJKVpN9cCPo+PVnP644i+U+xIs+eO/o6gKor+UVB1PRONsWnL8OdQ/fLJaES57aICkyY4J1btNFOdBj0zF5fCgmqEgsBszWF2aZQso5GNNOtHmbQ1WuWsZBExq3Wc1sTvWx7ZD1I8pW7tclbhS+kQuO9qF1nKM+uRgsA22gISYk7X4Hlrp3H29EVXcv+G+VA9VOpDXhJj8w0iuorzmVUn/WUfavSadog/pTCVVJQJc7XH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


2026/12/11 03:39, Andrew Morton:
> On Thu, 10 Dec 2026 16:38:55 +0800 Hui Zhu <hui.zhu@linux.dev> wrote:
>
>> From: Hui Zhu <zhuhui@kylinos.cn>
>>
>> This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
>>
>> [LLM-generated eye-glazing wall-of-words]
>>
> argh.
>
> Please have that empathy thing.  Understand that your recipients are
> humans who are buried in this llm-generated-etc.
>
> The first thing we humans ask is "why should I care".  So tell us!
> Right there in the first paragraph in three lines or less!
>
> Fortunately we recipients have LLMs too.  With some prodding, mine
> produced this changelog:
>
> : A memcg stat update which races with removal of that memcg can be lost
> : on preemptible kernels, leaving the parent's cgroup v1 memory.stat and
> : workingset shadow-node counts slightly off for good.  Found by Sashiko.
> :
> : This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
> :
> : That commit stopped taking rcu_read_lock() when the memcg is not dying.
> : With CONFIG_PREEMPT_RCU the task can then be preempted between that
> : check and the stat update.  The grace period which the css kill path
> : waits for ends, reparent_state_local() moves the memcg's local stats to
> : the parent and the update lands in the dead memcg.
> :
> : Disabling preemption across the check and the update also fixes this,
> : but it measured 0.5% slower than the revert.
>
> What do we think of that replacement?
>
> All the words you sent are potentially useful to reviewers so please put
> such material below the "---".  It is still accessible to interested
> people who follow the patch's Link:
>
>
Sorry about that, everyone.

I actually started with a short and clear changelog.  But this is a
revert that gives up the performance gain of the optimization, so I
thought the trade-off needed a fuller description to help review, and
I asked an LLM to expand the message.  That turned out to be a bad
idea: it buried the point instead of making it clearer.  I'll be more

careful about this in the future.

Will send a v2 based on your reviews.

Best,
Hui


