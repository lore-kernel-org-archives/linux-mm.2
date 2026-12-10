Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9C6C606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 09:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AlOIzLwB
Received: by kanga.kvack.org (Postfix)
	id B44096B0751; Thu, 10 Dec 2026 04:08:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF4E16B0753; Thu, 10 Dec 2026 04:08:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E3BD6B0754; Thu, 10 Dec 2026 04:08:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7BA7F6B0751
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:08:35 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id F2981A8252
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:08:34 +0000 (UTC)
X-FDA: 85527497748.26.DE8990C
Received: from mta0.migadu.com (out-5.mta0.migadu.com [91.218.175.5])
	by imf19.hostedemail.com (Postfix) with ESMTP id 294861A0019
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:08:30 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AlOIzLwB;
	spf=pass (imf19.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.5 as permitted sender) smtp.mailfrom=enze.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796893713;
	b=V+Qs+4n6/ftfa7g/QMYiLBb0UniZOSfFQj+tcAI3JJR4dRrUahwpAXK0M+8kDM0IWtKJtn
	fkJ3KR7lcuCObL1yaJkF0ywGMYh0TTjxzdva6HIu97dLtDUH/YlPvEyHUBS7+o/HWH629N
	4dNvMc47Xl3qO0qF8bHPLYIdwl3QUbw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796893713;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W36gehr4N4cLiEvnbqByKOBytpvwzjYIt57cNA9Vjxg=;
	b=GTMuTJX4I7tRi4YKew1dPRX3iTzZs+EPbpF2TDnVDiMTTAUnQnq0ZGupTfRtGetQA8HFYh
	RppmS1+tfOo+xiphhsXAHAZg+wkWmYrrbfsIO8P9mfnQAuQ0V7kHjv0q89+cvUcNrmxmb+
	DLuCp5R/KRqxyfVDMN0ymyJhhWPp2VY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AlOIzLwB;
	spf=pass (imf19.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.5 as permitted sender) smtp.mailfrom=enze.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=nYGPmpG3VaG8DrP2MjG2KmV36ze7a4qlHD7+t1OGSDg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796893709; v=1; x=1797498509;
 b=AlOIzLwBL4P+K3MS3fd6pj3VVZK8dqet/c8Jp23QYZs3LUlyhxWCSaS0IECiDw2fhYRGAHbR
 87jDXk0lFCdfBAEjcjIKFYJXnemxWe46FI5H7iRSn3abVmvLTiRMqnHNyH4CEj9pVA4IZpzmLID
 Q0+575f9X6qSuH8uoosd9aCU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 6d5248126c70c192;
	Thu, 10 Dec 2026 09:08:29 +0000
X-Mizu-Trace-ID: 6d5248126c70c192
X-Migadu-Flow: FLOW_OUT
Message-ID: <f8256750-6cfe-4033-86f0-cddef695f99e@linux.dev>
Date: Thu, 10 Dec 2026 17:08:27 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] damon/core: fix 32-bit overflow in monitoring
 calculations
To: liujinlong176@163.com, sj@kernel.org
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org,
 liujinlong <liujinlong@kylinos.cn>
References: <20261210024934.1501204-1-liujinlong176@163.com>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261210024934.1501204-1-liujinlong176@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 294861A0019
X-Rspam-User:
X-Stat-Signature: s9gpndcn6yo14dmgjmd37p9sy84n3rwn
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796893710-908113
X-HE-Meta: U2FsdGVkX1+ngAE6blLNBr9yIGX7nvlDEFS7e8XFkkh8EZyV5WpBtAvezMC/uiQb5bCgnGWXMwfSN6+NvQmIEokoI+iIeijbHPHBein+AVRFl1kiIS4H3Vpjou3qpzWtCxyAkpJzxTBHrPnMKbOlRv0R4UM5iKRJUv2kUiaIhL1uaGiOReePd3/SUWJDgjGeiMMHHu3vcUUqzRqAdXPShXZi1qrqX7y/ymIPqlO/YUHNt0LrfTCzp/mOR40LevreRKW6njqL/YHSjQfhWPk24c3qC945ABwz/Pfvy7CxcXFTg0RMKiF3/CXtNjOQim+iDQVzO20TbQhcBrLUz1nctJ7WwO+l3H1uh4uL/d+ap/OR4iaX0lQ+ErgC/axjreVWee3Fj6N+kiSIZ1k32YnUZyVwQ2NPQR82riTmyIrl80zcW8/J26s4amD0H99Uy3NJAx9yGPJzxqA5iDbeLl7NkpDJYetNupE3Ypicjb4Qo4HTHjeJtxxvU07gFq6j7J/GDWKUW4pzp7lnjRt4eHl8Ykc4h1wJomaw99gXR3X3St6aGK/h+7PYcI6QrbD7E9pRmMeU+NZC//8nv0GJkEVT/XA1Akr1OFmZecsNo2lrfdLZyF5/hg5jKji9CCLxX8gaiow3n53fK5Je6eggzFt3kYBkCywoqW7Yx3F1ZHBsYMKAnHz5B1/ApO0zEZXoAfJKT6jx+EOp7MUTqjXDLxnGHuPoQmlTJLpCB8HFdvOFGSjrW4fuLA3afk1ubf9ulo+zuJybkXwavxEIEvtB7/X44PHgy319LlBM3x1n6NyVLYUUupAKiwnKy4EyGDhBUBNvMVm51+0s1wJnfz5JjLp6vjGPzFk2xsPtiwKR8cjHq+6ApD9ia5ofdZ+4CWqou8Si/7hBoDmCPNo/WyT+5gU7240MTJpCx5Q/oGsKtz60lW710KJ2xOQN3IVv/RiwX5ZBFkpFvdhnM/q8W82F9zT
 aaSx3lrl
 uQ0N9dxvmJxc4yJMMIJIAWz8UHVUZbXgmGaqYKEmcWyv5D98WXfGmWjcs1wavcT4XeFvWjo8Xm5HvWZvk4PBZhfJhVGZZrNAwwQua2y+G4TQIV3MGqoGHjkJ9d56QipbwVA3AKyupftuc8d/mC3nzQPKQSGFiR/sbYsujSCYZDLAFznsotEP+OJg4KpgcQNTWtx+0aXJ1w7pkWAxQDBrGis2amSl3bLVECm6uD2VrWd9mX6VuFH1sYOS1cQxuvwWyOFmn9q2Chuf7tPz4au2QDiuID6oq8pV8s9F6nbKS3bjDd8FcG1VhEovhr1wowCJx1uwo2glt1njhPkizzaCIRnJ4/rNCzTL6pcyr52i5gvoQj73Pi1HuXm398zk8JqYocQ96mcZIRiWiL/Re/WtMnDSj/NuLo3hkAWt7Os6h4os8LDd4HyY8YuAjvEhOe5obxtQf3b9xyo0VWMaHEqCrs2kwOm1vTH7OSysZREl62rEzbwy3tljKFWCcefdYm418qBRp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello liujinlong,

On Thu, Dec 10 2026 at 10:49:32 AM +0800, liujinlong176@163.com wrote:
> From: liujinlong <liujinlong@kylinos.cn>
> 
> Several monitoring calculations in mm/damon/core.c multiply values
> in unsigned long, which is 32 bits on 32-bit architectures.  The
> products overflow under normal operating conditions with default
> parameters, producing incorrect results for region age tracking,
> interval auto-tuning, and region merge weighted averages.
> 
> Patch 1 fixes damon_age_for_new_attrs() and damon_get_intervals_score().
> Patch 2 fixes damon_merge_two_regions().
> 
> These are independent fixes but address the same class of 32-bit
> overflow.  The fixes follow the same div64_u64 pattern used in earlier
> DAMON 32-bit overflow fixes.
> 
[...]

This series seems to be based on an old version of mm/damon/core.c.  In
particular, patch 2/2 no longer applies.  Could you pls rebase this on
the latest mm-new and repost?  It would also help sashiko to review the
series on the current tree.

Thanks,
Enze

