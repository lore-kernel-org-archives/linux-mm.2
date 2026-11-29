Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E0C4606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 00:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T62xoV83
Received: by kanga.kvack.org (Postfix)
	id 751A36B05B2; Sat, 28 Nov 2026 19:51:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 729416B05B3; Sat, 28 Nov 2026 19:51:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 666F36B05B4; Sat, 28 Nov 2026 19:51:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D71AC6B05B2
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:51:26 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 55BBC140756
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:51:26 +0000 (UTC)
X-FDA: 85486328172.25.9F16431
Received: from mta1.migadu.com (out-140.mta1.migadu.com [95.215.58.140])
	by imf04.hostedemail.com (Postfix) with ESMTP id 39B5640004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:51:24 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=T62xoV83;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of enze.li@linux.dev designates 95.215.58.140 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795913484;
	b=G+gdotaXbOBkZTur0vTHewLIeB1Gu8lKBBcsHcm5jkWBoE9QuEyG58wPvePkDaN2XHV414
	IM6+49b1+Q9dDc+dcEGEERN8ASo9NNUtdJ+RHhDHPCmp8q/6tJr7t6Ut56MiHSY3uVA/wr
	/korCGxvrEPcvmHKq85suunca1ZhiDQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795913484;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V42FmPcsuY4YNNhaOlkxTR+lkTKFLGI7winc5BoW68A=;
	b=PeCSb6PB4aUKlemPa828xyLZWUp6rvOyb9kFsPelRbHuIY66ExZFKWWle36Vjij3Wxp1jx
	Mk3pEw54MI/EY8Llw9UTyZIL+uY+hRMA+yK+aasLD9GxkQ581ov4+7IqkEcOcQVKzjJRLJ
	kQLOnnepSO1D7UQl6K9Yr0fDQGnRzDk=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=T62xoV83;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of enze.li@linux.dev designates 95.215.58.140 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=S/9GfVlKDLyFPpFHtqC2+DB2a71OYWXO8VmBKmgNDBs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795913479; v=1; x=1796518279;
 b=T62xoV83MVfLwvZK7yp/1ND3qIdX10mNsvf29KC4tu90ElsnRA3ufZjs+el/6W9+UjtNnmRl
 iCB0405TIRmFmBHQ8hKg4YBDhZb7b+CAXDLuHYgbDsupAFaCSZIALWvMRy7lGimUbzkEw/jgVIG
 cnJXR+IfTFbuVgKDAh/IYOVA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4b6af29a2bffce74;
	Sun, 29 Nov 2026 00:51:19 +0000
X-Mizu-Trace-ID: 4b6af29a2bffce74
X-Migadu-Flow: FLOW_OUT
Message-ID: <91ff543c-613a-4416-9f34-c9efbfc40bd0@linux.dev>
Date: Sun, 29 Nov 2026 08:51:17 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 1/4] mm/damon/sysfs: define damon_sysfs_cmd_name
 type and array
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev,
 linux-mm@kvack.org, Lian Wang <lianux.mm@gmail.com>
References: <20261128222959.585723-1-sj@kernel.org>
 <20261128222959.585723-2-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261128222959.585723-2-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 39B5640004
X-Stat-Signature: 4j5kp8beobstck4u7wtryqtxudg5mnoo
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1795913484-137524
X-HE-Meta: U2FsdGVkX1/OEacXLZWpAkQ3FPN33Kvl4fS52PApwBEgtd4sKXatSoeJFk/KIfMh4n3z+sXSqvYuXfa5MkKnVEclHSk/rv543EnEseU6U6/iOUI0FR8It9GKgO89CdJD9/Q8D0HHIuarUnOydM6DMYjdaG3YwH1A2b1CNkiSzfrfWeYiECO3lMnvUjvySDTzEiJKfTzqYSsZnJvVkLBEcFBYFpQYPYDkKlXT6OpqIZZwy92HBNmEyoGLKNQvrDMO78p+DVb+xpz21Z1o5T4yYk5tQgLEo5uyOlRvGXY/mYQOgtCFU9/FMX4ZUgGfeFH/na4dlS6GaroG9mllzDnIBc537hlPU3NQUN5G0iMxIajGsO7VgQyGO/3nXH/P/DtXbya9jm2tJ4gq2p2bYsTxXq8cujj+8x/I26HnYOfWl3D9Q9rCBxE802A+j4BwuzH6TyZiGi+6glXy2EKbn4/FKsXgnIbslKkBkyrShyTSm94K3Cu5lb0q0aTjugJoL4+d0KLtRVoUo50rkHmV1RYVMtv7J5hsxjGU++jA4YQTSlbWmD0YvdMZrO4/WcWTZKDFZR4h+q4mtR0UEgsBmJqv+1Xd4uzfDvHKQpakUnKjnClQy5YlrP7CzZFPot/8yuen9izvHwvkLujtS+WRiNIkTzCNHo4so2GMiX85GBcvub2fG1elZUewCdXrQh8Bsk50p6Khga2PMZdyPz5eSU/dyMd4V3OSSFii62Mg5K4SdqJrw0Q/HxaSpGo5z2frBokSOnO0YN6lGbkAeUJ7j/JS7JQSVrOTbk+I5LnnmCgO5wwOMC4vz8rIveE1tPKnD0pENsKYKZBwsoh6j5jFKi1MCKJd17QOqdJNR35Ocw3vdYRnLHShSPcrZHWclnX3DS9VKBJgHAEPzfMDPgjeGpx6nZuQPuS8pbi5xtUIt8Fh//Qdd0PmUt9YTP/dxoO2VhaDK+MqgbStJbllpc9VxuK
 ACr3fcYc
 tmqmk8v1pfCQWnk+7Hv0jmqOqNvrfOVVpjiFqhxsTFmflb4LtEEgXclR5tZn9QFFqWDUZf2uuyLYIY4Xl+u32ywEHAc2RSQfL8D332+ftXif4c6I1VC5wlZN/UexBnu4lwx0LyOHx1e4iclICEd5Xn6GnVFT2PJtf9ZXOb9yiwZn5hyuPVSQVK/tFWUUTS01PUs+9bCm01etPNIDV9KGoOHv3SOyxq8bGkwwIr//he384NY93p9+oHWLLbo2v2R9l9Mu7T68ZqjIh1w92qY3F+2GXe+RJYLprJgqF4TNIoxu6OsFZ9hW+2gsfS7PayjtZry7bH/ZYWTaxRJfeilgjqriudSWbnL1Vqa5kPt7h2N4sYLHjaAXQpjyjWinZUn+AlysG3gLm4+WOFYW+Wjtt/nQccEPYy6tFGhrohqKXtQlgvX1dPwxbj42v32clctBu05RGqmq2YCfHlgoKmWZ7oZPzSKz/9sr0PciyPuYITsbCEb/jm95mPXZ/dISy8IjYKTDD35lLBb2Cq0JZoZgXeCDRCj/MQ/Bp/R5ttZzZuCYXdTNjHOjrhIx//20zXpTFV18J/rtJL4GWz87twMEsUxq2jSbBCPadWhF1GJ2byoDluJsDLsxY+UthJIQSx/aq4JLcnZCLxLDNjmFyI0dpUhO8+w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/29 06:29, SJ Park wrote:
> Define a new struct for kdamond state file user input handling.  The
> struct explains what user inputs are for what kdamond commands  Define
                                                        ^^^^^^^^^^^^^^^^^

Missing period between sentences here.

> an array of the structs for all existing inputs.
> 
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

LGTM, thank you.

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze


