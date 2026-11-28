Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A3E2606A325
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 15:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w3UxV989
Received: by kanga.kvack.org (Postfix)
	id 029216B05B2; Sat, 28 Nov 2026 10:44:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F1C2E6B05B3; Sat, 28 Nov 2026 10:44:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E5A5A6B05B4; Sat, 28 Nov 2026 10:44:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BE3B46B05B2
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 10:44:11 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2FD17A80C4
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 15:44:11 +0000 (UTC)
X-FDA: 85484949102.08.DDBCCE3
Received: from mta0.migadu.com (out-97.mta0.migadu.com [91.218.175.97])
	by imf08.hostedemail.com (Postfix) with ESMTP id 94429160008
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 15:44:07 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=w3UxV989;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.97 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795880649;
	b=AjZJ3zFOKNewvPmhoPHT2lmvchxjwKJHKTYaosUP0d4ySTK1KTKGVUuBqFpmYt/IT7AWpd
	KT3N/YxTsQ0VpoUbWAaWlvFBJT2rh74HzxRKBXfPx6XOQ7TiWYq0Grl8iYDR3MM44h9GSK
	x+vWFFnxvu2fVb6caYhywHEuyZ+BMYc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795880649;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZR6I+uCGRcQT3VQP/n8Qi6FOu1zxOzGggkpwg44+RMU=;
	b=0f62x3TKWQcc8OCLHzz6n0CBMl519KieiXx+wD98BBVmVzm2R4X728DnrS1t/T+4/FczFA
	PDS70bLkFCqY1t/mqjrSvkQRHxg5VVIVDMDP0I0SIGkegCaa3bE9SpGaTuDmIAK4u0L/2+
	9RvmKq6tD1WBInX088OyGQD6bYMFmp0=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=w3UxV989;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.97 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=pQk3MK1YmTmi6DnhfbMUaQc8WxCiV16KAvJkYzlxz64=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795880645; v=1; x=1796485445;
 b=w3UxV989u08Hi1TqQe8xz2hFBAxKVo/PEWM+we6NDoByeshAYdPF8/whKdRVqmxZRodl+lsV
 Kj7r31AHwtOWEj3QKkODXuLYLmXeFP3tQxLhydAc8QeagyzXndo65eJebNxnD3HBPIGvoyzuLND
 PHjAcLZB9bXcjFPXw1AyD36c=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id cede9c7748931972;
	Sat, 28 Nov 2026 15:44:05 +0000
X-Mizu-Trace-ID: cede9c7748931972
X-Migadu-Flow: FLOW_OUT
Message-ID: <fd2dbc28-cd64-4e66-a6f8-63733786fd2f@linux.dev>
Date: Sat, 28 Nov 2026 23:44:02 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 23/27] mm/damon/sysfs: implement submit command for
 report producer
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-24-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-24-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 94429160008
X-Stat-Signature: i9reihhsky69b9e61bwejwqhefeaozs1
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1795880647-438196
X-HE-Meta: U2FsdGVkX18JOkB6wxWjhDojPuWdu1p3ccXc2qsGJepWpzE4xxezm/LsmSBg7wYvualQpcSZ1DucayDC4l1QeBZ0gKTZ1peW8jpuu7vTbR96UDeCs1YyH61CSYtSvH+IULV/KwQ1EcYSIXV3GGQTtcXXfK0MeJB9jMg2ZwTftF9XtPuJnhmT+xcew+SYLstgn6RFbeBGlyLsJYMQXcssrpLSpW7GFtPIsaLaPWZIBAUm9BhTzXWvEtHzs4SDvD4RKXCbLiQsUOfZ5oU9kOI1b0GUNpm7bgYNz8/IbuGsR0zzgFaG9VJZo77Hf66xZ6WysVLvCx1iZLC6f8ldIQOKt4aJOJwmhy3ufzx+kuhyWWuzbxrg9CJZAyOBtr7K2+L9szj7eYSMsVwKHCLOFojcsQRxOtNwas6uPTguj+fMVIckmBkA3tM0uLsl9SBUx58HOT4sDkHQbXxjGpGS+Bd/04Pudk2JKAei2BGEZPn3goFXVB+LkekHGYA9Gq7WBiao502/VIgMAk/xNmefSwExijIArkMrPpqR0qoXDp1EnXIJYoAKd4hDDePJziyCEw6kbCOl/JpMZQNgG5xn8sluspXfjSGwfl+3Go/XE01T7ob0YhA7AexBP3ihAmr/CRVXuKMzFqdirj3ZmB5S5Xx+VR68TUpPqH6kB0OxLaow280BQ9arQsDVPRP/Y3gPsGFKHssJY+0cMSWoMyUVtPqrHnoI7GrRDQezijhlzOzaBMfct8oSMFNvGyIzW3CCD3UAELh3Szu5mCJcBp9bYfVR1TPotzmgL1h36yXSdiMjm7zu8+6A6ZlbBTQEaeALfmZZRG/pZj8TTXbkFamwezjgQfPRKXfhgoqTvjNgcFH0ayvq3GUOtHLII3RjC3iX5zP8viJycyxnPOvMAs5lfP928Ocm76XYmGYd3FS4jvJyWdixPMJLrLkgWmFt0cAwfnhdz7T+be5lulFL2pbDr6T
 ZUJQXgEe
 I4dXjXhDNDVc1+6A4RXe8eoKwKKwmahrGdIWhklmTf4P4xZeAycEI+LxS+GaZBDhsU+mSq5ruiBIMN9cfOI44OiAGNP2umKPubuIdttPqMJtXo8aEaEWLiN8wpT3hbqTbjKYafzv0r9jJyRYKD9LQOOTYjOROB4UaLKjHmfw3QUQ0Evp333bt7USKrUQpyLWExW2Cj5whCdfOhwT6vs9JZrRzuGEws7Snsc7+GIfK0n7zwyyXeKFQEpmNwoLS+KiXPBuX79U7ej/uA46tLeWIQMLIG0lgudeN0ndYLJ3DAo3yP1Wd+07sfZQDUE3ORkS64dl0BWmeKnAY9f1umzpdSj7I/g8r4/x2gEk61Dn4Xkf4MAmxFeZlFF05gDGWVJD4ZBvq/BcNYPTdKV8jpse1BucPfQnjGj2a1oNp2fyq5acsxqyDcjOJk3+JYygQPmIv/8zn9ZYQ8wHrd+22Ut9vAayxfgcDtme7E15oPRF3t3kD77UMs9HZjmL2yachhZTLMbCo4XGDp/+ZExffKRq446YrNA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/24 23:36, SJ Park wrote:
> Let users manually submit a report of a data attribute for a given
> address range of memory.  Let producer_state receive "submit" input for
> that.  For the input, generate the report based on user inputs that are
> written to the appropriate sysfs files and submit to DAMON using the
> core API, damon_submit_report().
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

