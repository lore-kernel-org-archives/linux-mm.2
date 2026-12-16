Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C333606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 09:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=uni-hamburg.de header.i=@uni-hamburg.de header.a=rsa-sha256 header.s=rrzs003 header.b=hNGh5alf
Received: by kanga.kvack.org (Postfix)
	id 692146B05B1; Wed, 16 Dec 2026 04:19:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 669F16B05B3; Wed, 16 Dec 2026 04:19:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A7306B05B4; Wed, 16 Dec 2026 04:19:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 39C336B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:19:34 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 631C9120773
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:19:33 +0000 (UTC)
X-FDA: 85549298226.16.0432287
Received: from mailout.rrz.uni-hamburg.de (mxchg04.rrz.uni-hamburg.de [134.100.38.114])
	by imf17.hostedemail.com (Postfix) with ESMTP id 1A97340002
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:19:30 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=uni-hamburg.de header.s=rrzs003 header.b=hNGh5alf;
	spf=pass (imf17.hostedemail.com: domain of thomas.orgis@uni-hamburg.de designates 134.100.38.114 as permitted sender) smtp.mailfrom=thomas.orgis@uni-hamburg.de;
	dmarc=pass (policy=reject) header.from=uni-hamburg.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797412771;
	b=lbqjLOz3/k8iU5+qt0r+ZOnLNBvC8JzV1PDe/E8Ka+PW28jjiptBCQECGsTUteIx/WgaSf
	vlMXreAPOMXJklxxCq6WsDJoyZOjG86arIp+ORrIR2uhXu7zbSqKhlB3dHU6MX2pGYmthw
	XHQDY9Ijs/aEke12TbjwPs2bOAQuwig=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797412771;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0DN4H2/eudhGZ1eDP1mPpDQVSjqNERQXF5DFzlCkrcE=;
	b=dg6vHT2wlev7hNoBZYhWGGuzbxgaxaZtUmrR5pZW8Fdew+J2CYo7Esjs/AQ6sMwSzORnWv
	AMi+YLNPZelAuvYa9JfsCeCTWXG+EMZsK0cdhLF5R1Kz7QNhtbTtPKcsgHItSdjA5zRTxc
	h6PdKemJPHhENQXuGVadLfvugngpkLI=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=uni-hamburg.de header.s=rrzs003 header.b=hNGh5alf;
	spf=pass (imf17.hostedemail.com: domain of thomas.orgis@uni-hamburg.de designates 134.100.38.114 as permitted sender) smtp.mailfrom=thomas.orgis@uni-hamburg.de;
	dmarc=pass (policy=reject) header.from=uni-hamburg.de
Received: from mailout.rrz.uni-hamburg.de (mxchg04.rrz.uni-hamburg.de [134.100.38.114])
	by mxchg04.rrz.uni-hamburg.de (Postfix) with ESMTPS id 4jq7f70vtDzLlgm;
	Wed, 16 Dec 2026 10:19:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uni-hamburg.de;
	s=rrzs003; t=1797412767;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0DN4H2/eudhGZ1eDP1mPpDQVSjqNERQXF5DFzlCkrcE=;
	b=hNGh5alfktyNMfRBVtJoIBXcgbpvfxGVEYbqzwDXLBJkigR8AeNgpbDt5cW0tQRRGEiQBH
	e2FvD12DIoOzq1tTtmCCQJ1lue6z1i0fM9VkB5lTq3J50p3Hzw9aPDa2yleKsoXBLx8y+Q
	JkKQHLdOHVDJQyPnyWQvu9ypjHWdUs2RKTsd0jup2Zk7t8GdNexGE/B25DhGK9dK/wEZ+k
	EdtoIm28jof+CHpwx1VNoeVW6Q6rtA2uT/brO5L318a7kvlijsjyPlh8fT5ojpEvgn6pzj
	mozaxt6sZ21dCbvgp0LFIUdxQZ5iD7C0p+YV97gWILQ/4d+NofEa4A4ESbrESQ==
Received: from exchange.uni-hamburg.de (EX-S-MR06.uni-hamburg.de [134.100.84.89])
	by mxchg04.rrz.uni-hamburg.de (Postfix) with ESMTPS id 4jq7f64z24zLlXt;
	Wed, 16 Dec 2026 10:19:26 +0100 (CET)
Received: from plasteblaster (134.100.32.91) by EX-S-MR06.uni-hamburg.de
 (134.100.84.89) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 16 Dec
 2026 10:19:25 +0100
Date: Wed, 16 Dec 2026 10:19:24 +0100
From: "Dr. Thomas Orgis" <thomas.orgis@uni-hamburg.de>
To: Balbir Singh <balbirs@nvidia.com>
CC: Bradley Morgan <bradley.morgan@linux.dev>, Andrew Morton
	<akpm@linux-foundation.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>, <linux-kselftest@vger.kernel.org>, Balbir Singh
	<bsingharora@gmail.com>, Oleg Nesterov <oleg@redhat.com>, Yiyang Chen
	<cyyzero16@gmail.com>, Shuah Khan <shuah@kernel.org>
Subject: Re: [RFC PATCH v2 1/3] taskstats: add TGID lifetime task counter,
 version 18
Message-ID: <20261216101924.24baf1b0@plasteblaster>
In-Reply-To: <d23840ab-2eae-44fa-bcad-d4a27032c719@nvidia.com>
References: <20261215112109.2101048-1-bradley.morgan@linux.dev>
	<20261215112109.2101048-2-bradley.morgan@linux.dev>
	<d23840ab-2eae-44fa-bcad-d4a27032c719@nvidia.com>
Organization: =?UTF-8?B?VW5pdmVyc2l0w6R0?= Hamburg
X-Mailer: Claws Mail 4.0.0 (GTK+ 3.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: EX-S-MR08.uni-hamburg.de (134.100.84.91) To
 EX-S-MR06.uni-hamburg.de (134.100.84.89)
X-Rspamd-UID: b4b044
X-Rspamd-UID: 3092bf
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 1A97340002
X-Rspam-User:
X-Stat-Signature: sk3utdbwih1op1j5h7qmusct89bz3nhw
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797412770-977419
X-HE-Meta: U2FsdGVkX188RrSOLldOsYEONSNx+IGUnCYNufbUEJ6eg3DA2rzD2UQcsAbfbzYDFZqn6dtLSfF6i4lX/I+Ug0d/gq4YWySVlrzDbsroqcVx1fw5xL27RWAWhHBWmZobVq53zaGEvLyLvjg8SWEDI1UR2w3w7nZbLErb9Qtig7FVUBShkAdrTtMdpC7Yx0RLc1S+EKX+Wa991zJQ9vOmnhiSgc2LeEDoBy4dTyTkR+lsEpojVIC/U/Z3PQe6R9Rn1CtDWDNQCZQZNCEBolSOSmjF6zLo+uYp3bpHDIigIUpFqUq86mRi++JXQK00GsrVImZQPz4kzUCcujlrqp/mnVZOqPjnHg/J6bWUebV7QtYkHxHKEjlYCsltTNZhFlQIzjRO3iaFpz/dc1MQ0nxjQpWEXtr52t8uSJh3tXOv6foHo0seW/ugkhyD4uPuB5MHVFt3nyLqpC8zKVV8gZ9CJ9Qxg1xHYD5YVrVWQVsSWm3uWfzfQnfMIb/yRhu/77mxAnwm343CULyOq+UGGNEtzVm5uSN+iVsUyzseXTHqJhDr4/FD8EsnghSpwt7jtdmJOTMJ+BXKMXzva38eWxDpZPQx+AwpZnLFe+V3TCqaj2/9hlR7rR94sx2TWOQWx8peCkYha/VmMFzeIvpBWG8BuW89sJTH6gtAC+nKPv0crbjemcuGuf/MUW3+TApRaGnc11H1fJN4Qor+WeJkZflf9lv/0zbx8KLY9XmHyEloTpxEQKuyGDoZCn+ezg1TiCaTR750KNzGKxo31DiMVx5bH50Ryuu76StaF0LokmYGOl0Qnq07bqfpg9RFRxKGQSFRMkwAv1IC1/I1fD2tboBGnfiuMIbDbGTqhAiI/uSLByUQWlK6uQM71DuDbjXJduHOD+rl8bGzrcXNXKBGUOYBzYDClR01vLGetocld8woaIeAR+j19/Hv5Cfm8uSXV2y5fSRr9EQrTzJIIiQYGQO
 BGDuURIn
 2uC2zkQ9AoEymFUAeSX+MWFTl+Zx8YBc3Y4QQ/ZhwPUi69OWG5JQh/NDRkT1IrxqF4Bo/91FHwnU8cUWxbJgYzJf0j0kuTNlaUNQTRkXlKxTzWtbQH8XA7Lao2lSw5BYF0g0AZWe2ruHAHW9Caj9YbbP4QGUIZjQm6ijjy0P2exnhA2zu7b8H13L+hfMwclRmMETTVJOfjKkhOHG0ae201ZCc9PkO4pLcnAHFSzuYOvkviFxVg4WmJJWEv9mMA/Wa8UDDwAXK9Oj1vzzvcsO9beiPlTZcnWVDGC0nwjdzLCuRMseJbTVPDYpJoAQSPl0fGj9Y67tN4frxnm2zwFki6vRCmJk0VfXZIg16qtut53HVNuvkMccYkI88VHbpCSIBCqOq1QoRiufbRWYdpemnfQIb7ncAhWD58x/yYfmYS4Vxyif9+NvYzCuy0+9X1DsZZDq0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Wed, 16 Dec 2026 14:09:41 +1100
schrieb Balbir Singh <balbirs@nvidia.com>:

>=20
> Also, what is the use case for total tasks ever?

=46rom my perspective, I want to be able to tell if a program utilizes
our HPC CPU cores with many threads or with many processes, if a
compute job starts lots of short-lived processes or few longer-lived
processes that spawn many tasks. This has implications on job
efficiency and also can help during troubleshooting, for example to
know which parallelization mechanism (OpenMPI or multithreading) was in
use.

By summing detailed task stats, I could be able to dig deeper and
compute mean/minimal multithreading, thread lifetime, to tell apart
openmp-style worker (pool) threads that live over the whole time of the
process from (less efficient, usually) ad-hoc short-lived threads. But
right now, just the total count of parallelism is good enough. The
accumulated CPU time and thread count already tell a story.


Alrighty then,

Thomas

--=20
Dr. Thomas Orgis
HPC @ Universit=C3=A4t Hamburg

