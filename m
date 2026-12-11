Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A660606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:14:37 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id A0FDE6B0703; Fri, 11 Dec 2026 08:14:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E5EE6B0705; Fri, 11 Dec 2026 08:14:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 922EF6B0706; Fri, 11 Dec 2026 08:14:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6BB676B0703
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:14:36 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 476011A09C1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:14:35 +0000 (UTC)
X-FDA: 85531746510.05.34DD5DB
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf13.hostedemail.com (Postfix) with ESMTP id D7FC020004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:14:29 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=none;
	spf=pass (imf13.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796994872;
	b=Gz3wfHbigyonBbFCPfy7vUTw/ilxTncmmzfK0wozKFKlgfkGrR0Xx+56309tb4h1z5KMpQ
	We2m3FD1SUBJMl90MdokpMZU4SpUj61qQsWRwiErbHyzHzch04CxUmUEFS+as1otN/8Vpc
	xshWiO1VukoOmnNl4qxCj/mQONeJgTA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796994872;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+UYda3tLGzEkOlL/5+z+ZMishRjhzjZM1p2WEzrv0sM=;
	b=0Xp8qrs+Gh1H1opmgWO+ue4s+pLkRAN5ECmSOANneL7+ooCuIYkCSwwK5jAS9pWCQsiaN/
	7Rh98TtNaGVNUgGuQWpTR7mB2KNNLYYGxcwXoRmnhJv2rwWL99MLEJnJdH0ITZUmat1XSu
	eLYxyyaiFO9pSufNj4eEGFltn6OxKZI=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=none;
	spf=pass (imf13.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: c6d389acf56411f19a56ed5b684f684d-20261211
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:19bb9288-df39-4ccc-a401-46ce14791956,IP:20,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:15
X-CID-INFO: VERSION:1.3.19,REQID:19bb9288-df39-4ccc-a401-46ce14791956,IP:20,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:15
X-CID-META: VersionHash:7db8b62,CLOUDID:f884db15748dfaf9976a88bd75ed2046,BulkI
	D:261206142458ZEUJ5M5E,BulkQuantity:5,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil
	,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,D
	KP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: c6d389acf56411f19a56ed5b684f684d-20261211
X-User: lienze@kylinos.cn
Received: from [192.168.3.106] [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1049662643; Fri, 11 Dec 2026 21:14:20 +0800
Message-ID: <e5ce8f2e-f484-4f2d-8801-cba2238c88aa@kylinos.cn>
Date: Fri, 11 Dec 2026 21:14:16 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/damon/core: fix pid reference leak in
 damon_set_target_pid()
To: SJ Park <sj@kernel.org>, Aveline Noir <jm5905938@gmail.com>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org
References: <20261206183846.86531-1-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261206183846.86531-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: jzwdnja3xxm748hu57e713jted993hr1
X-Rspam-User:
X-Rspamd-Queue-Id: D7FC020004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796994869-885014
X-HE-Meta: U2FsdGVkX19iy6e42yivWnyihQA5W/dEFgBugb4msZVNCv/ZkrhIykAR+pgaeRFHE6Z3vQZoAre263MNrU2SFlY574i7682rnngO4oEq/XHHdkS8TYg8xBFIh2Ujd2hOTSGcNiAc/uee4JBLzla7sH60Wuo9NO/uoBD0fb+zaTpO/pazhMGSDUAvAskfz7dZK7SJ3wOcB/bDHu22C0drPdFUlJw1naVetdEiB3/q1sdsy+pljboLFTNAL89pzK0ZY7XtA7j2/AevL+yUJxfRDNc2vJ97quwgl/CMpouAm7rKL2Quk2NxzASO/j9R77w7cWdC1zTeRc8ZQkV7rQQEOQKzY2u7nXr/gNkZSnv+1z3/GfjNVbK9zu+MKrliji0/jS3Mu6cH6HzTMGDX6bebtAdQ3qlaBtKtiH6CJ48Aj7YEOo2Q3bFwsx4KYi7d9wEVu5PjBph3srbA7tauvaUoIx/AwSq558Do3AUFLMZd+6QSSpN0NCG0zXh/dQZMydGewoMWrdhz1cb5lRLo5/zDw3G8aWNZLwD4IoZTEqMlHEGya/QmlvEnopomCsvw4TT9lFoLdKtGKrzqz11fNhfQHexSYSHIT5Hgr2Ox9rZ75pAd2YZvKtZmxSUoUdDKKj4zqf5AiwiN/pQLwEVE0cjF0pIYPuS9DtGHdPTF59xI1WCiTqwi8qpXF/GIzZrmqKb6RHcYTqdBo9yncKUJOQeLeO0wgC6lEkua6d+3s10rHHMPWFgEiJHvGyqIqYPdA/kc86rmtNUztum1m3JXhw+yYMyQ++TJKPtugg3B7TdDotUmY4yBDApPGt0Kihw6hbQU8vYeQXz0PNtc/dMiZx0LRoICOuqXquFwerXYiVaMpQWhsO8gvGwp+L/BNboqlNDzq/SrYZ+ezK1uNcJdqHWXzuKJotAl4X2p/sIxoy8bg/7Ifs5gai4y2HQwStIT1+lCrnyeACbd4XUt4yWKhzc
 an0R+MrE
 UubVhM5H0hCdFclcBM/Z1Om5d/yjHN/RDTITSUvV8ZCeYu5kJ//SmJVpFbykouNyEz4F2ZVWlocORI0Vnby1ndrkAFlx8mdnmv1S31zfNdZyH+6sYmhLz77PWlZS3e4X2NWzxjhHqyxdiTj/+UEfeWWBYCrcip46YMwna
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ, Aveline,

Sorry about the late reply, and thank you the review.

On Sun, Dec 6 2026 at 10:38:45 AM -0800, SJ Park wrote:
> Hello Enze,
> 
> On Sun,  6 Dec 2026 14:19:15 +0800 Enze Li <lienze@kylinos.cn> wrote:
> 
[...]
> 
> In my humble opinion, however, asking kernel-space callers to use some
> functions with a caution is fine.  I don't feel like the rule is somewhat
> really difficult for callers.  I'm rather concerned if having a guard for
> unexisting issue makes me confused.  If the rule is unclear, we could improve
> the documentations.
> 
> So unless I'm missing something, I'd like to keep the code as-is and improve
> documentations if needed.
> 

Agreed.  The callers can follow the rule without a guard in the code,
and documenting it is a better way.  I'll send a v2 that only adds the
kernel-doc for damon_set_target_pid() shortly.

Thanks,
Enze

