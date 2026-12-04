Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E5A8606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:57:26 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 5CCBA6B05B4; Fri,  4 Dec 2026 02:57:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A49C6B05C3; Fri,  4 Dec 2026 02:57:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4BA136B05C4; Fri,  4 Dec 2026 02:57:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 232096B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:57:25 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A609B140206
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:57:24 +0000 (UTC)
X-FDA: 85505545608.07.4F07AB9
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf26.hostedemail.com (Postfix) with ESMTP id B5998140003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:57:20 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=none;
	spf=pass (imf26.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796371042;
	b=TnYGzIR3PuWHAKfQQ8yKa0Q+3JVgCzP/Kd6A2Enl+7QYnTvkVxWwV11JGU3Ef5zY9F9NGT
	zRLY8XhLzM5mBfVtpfO+TKOF+FVn9pbjF5c0B7HuNElfdLILhMP7nTvFDv2zRDLtlkmWKX
	YUo7Aj8fkduQnLfEykk0/NiXDBxXNz0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796371042;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7gIOzjYnqU5u5+s01Q8YxCuQ0z42IywHpxwaaGLDI9I=;
	b=DszUkrWSljqyj9S3a1pCT69H7BDxuPovlhXwK1ZgM+ITZDZrZVX74au2q7zRYcQ9n7FCHk
	g+iBm6eMxUaDS5tD7Kuygvz1NBbzscv/yzTgq7bjgsnwoxh3oE/MtPk9ISeuOCwLEyIaQc
	wmmw0mxWUe3jzsGTC53UlQZr2vR4Pvw=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=none;
	spf=pass (imf26.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 4e629820efb811f19a56ed5b684f684d-20261204
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:c3dc110d-ecaf-46e0-911e-2122df558f4f,IP:20,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:20
X-CID-INFO: VERSION:1.3.19,REQID:c3dc110d-ecaf-46e0-911e-2122df558f4f,IP:20,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:899464cca8d85eb5654f6387084901fa,BulkI
	D:261204155714J3XTS5HR,BulkQuantity:0,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil
	,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,
	DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4e629820efb811f19a56ed5b684f684d-20261204
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1700587904; Fri, 04 Dec 2026 15:57:09 +0800
Message-ID: <e8367531-9f4d-4197-a3c8-30b05cea88f4@kylinos.cn>
Date: Fri, 4 Dec 2026 15:57:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/damon/core: preserve deadlines when tuned intervals
 are unchanged
To: Aveline Noir <jm5905938@gmail.com>, SJ Park <sj@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
 damon@lists.linux.dev, linux-mm@kvack.org
References: <20261204-damon-preserve-tuning-deadlines-v1-1-fc3aca86a76f@gmail.com>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261204-damon-preserve-tuning-deadlines-v1-1-fc3aca86a76f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B5998140003
X-Stat-Signature: o67uk8ezt1rog1uw4t4dqxgdbe59qjb7
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796371040-336390
X-HE-Meta: U2FsdGVkX1/rUqDYmMlZQ1KE/9wDPfojWTWLHnV3C7IWFeuQ6WFhgMdSS/8LB/YIj2kN/qhDUr6tcohJu1eBMNTbx3H6IiIOBjlKPFwbx0rQUrS4hWGU6eS25b+y+XoPi0hEzwZUOgbUn1kvNsqsWxb4gKY0F9AgmeyF5/fDPLSQkODui57z/YMZiCKEce6ns4weLuClV7BkwsqK8ojTM9Kph2MUn0c+2FUCm6Wi5S0Sq9SclyxFESmn6nRDKB4cfj+BJUl7herl5/Ot5RTI5YGCjgXk325IkAYNgmEQbTy4ovO2VkV9OJt1fmNNRiTmIHfv5DGJZ7yUm1UkvaHPFHOdN3engeHKLUwePbi77HvyKDBP+ic+y4Z4dIxyIapfVu2b+8e2El8szGYRGJwFdTxIFhXXE7ZzVF7JAMA9zQJ1vnAGchgfRpv4LexZF2d09BKUC9xC7W++5AuoAfc6RefhhyVyqoY846Q9RxPMcobK5+xwKamZMD59/nmbTIQXP7Nxto6cM/j9WRq+A830/mr5wyjHRX+AjZnAv5CLYBCVJWCHIWMPPjbb5QXzqeD5IbYyCI2/v42EjoQAaRfuyIYoJ0kBqNAdA1LePO4YuyCCSoOluv40n30ZGoxUGFD3EQww6wAw+V3azqT0kq1306eNW2W7oYBoj4FXo57yWdezwNbTCQWO0qB2lmRfhZcIy/gqvMwUZdTMt8IDYFLS6NgAG0Vizkyo4aDaeGKeAULfPeXXZ7n3WEF3YpUNeVLGXbK/R7jvt1MWkC9NZIPJyo7AI2ioLx9RFt1o0yefix3hk2/Lrs9TcqjSWcsam7NdsgEFy6oDpci+W7aTjrCwH8t1sJX2z0PAQ6eaGDvuSHMyIA6eyIrd2DcoIrzbl/HJn1C8XoGWKkLQemk39RTw7EIA4/vXSUWKo2AjnPH/UgZ8A7IZ5Wad40DGJI0e1s0qUspHFJ0e/19YpMQucpq
 UStG16D7
 eLbFbJC+fR9uFFZGrbLpnA/ZdO7Q4c0qYGMFNzMF7a+XER3muL19/xI8vYtMwW6T1mGG/oHxjdG8NBp8gru7tXXjHkc3t+LLbJ4/+EpiLgw7yC0PcR8dJMJlrPRsR/s6QEVvj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 01:47, Aveline Noir wrote:
> kdamond_tune_intervals() calls damon_set_attrs() even when clamping or
> rounding leaves the sampling and aggregation intervals unchanged. This
> restarts the ops update and DAMOS apply deadlines. Repeated same-value
> tuning can keep deferring longer update and apply intervals.
> 
> Return early when both intervals are unchanged.
> 
> Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Thanks for finding and fixing this, Aveline.

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

