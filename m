Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7E54606A697
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9SVnWpk
Received: by kanga.kvack.org (Postfix)
	id 8046E6B05BD; Tue,  8 Dec 2026 16:28:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B5316B05BE; Tue,  8 Dec 2026 16:28:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 655FC6B05BF; Tue,  8 Dec 2026 16:28:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 366146B05BD
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:28:56 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8D9FC4020C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:28:55 +0000 (UTC)
X-FDA: 85522105830.27.A73722F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 8547FC000D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:28:53 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T9SVnWpk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796765333;
	b=0kF0arSKlgWA63aRivo2GFG5h7AwG42qbSNe4uS4JOWADTKQpVxlEbcpyeydXyxpjZzLNz
	CrrU/VtAvuqnDOhDxW/2f+6XH533d39KBpo7UXuGF/LJ+hQPO5D6m00W1CgnQkC05i+sBD
	s6LOylcssb9QL7eb6jzJxe4gI2zmp2k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796765333;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oSg4F0cl3rTH9D/J2ci3TMuhK5ibowyB08o3v8DDL4A=;
	b=xYoikao7ADQ40fbd+8m8KbgbiZ/XM/GpXy8pQTZ84nUGDvnUh3K217usVMVnI+J/HIIhgO
	Tg8jT2heTh7j4lBVqAki4l2g7LOkQisvRfC5CDOVDEu/8D8pe//DRa5dj8KZAVnuJz1BEZ
	K+MXCGoP/1m2bcSTZr3EX0GtL3GCCtU=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T9SVnWpk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CEE4245708;
	Tue,  8 Dec 2026 21:28:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D6A41F00A2E;
	Tue,  8 Dec 2026 21:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765332;
	bh=oSg4F0cl3rTH9D/J2ci3TMuhK5ibowyB08o3v8DDL4A=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=T9SVnWpkJp7dRoYO9Ws1HnmiUtBRp8mKd7TYCfv+57bgRBiIUATCPjiZ20eWXqMi8
	 ZZaRkRDu7ziDJuGK56GW4Cqz9Me/SrMyWY/1D50OD67of7Jj8AsEfEsN9uGj627tJo
	 UBzucdrDDW67s8dCAishTwsZXr6+sqd5VaFQIA24sQQASJi4ESdB+wEXYcTA2iPyVU
	 FobSfiVtdrzqPwcxGLl/jtO8bcgQ/T+hR98uLXVQa+FezE9YEtkGwRl01AvgyE1nVl
	 KNnKA/2J7BYLOVXNA28bNNugYIwST5ita9nAjasBci4uGGi9PRbHqo+4gIoxDdwWOb
	 ZYqMTiSgwFK0Q==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 9D8B1780043;
	Tue,  8 Dec 2026 16:28:51 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:28:51 -0500
X-ME-Sender: <xms:k3YYa_Cl9qTFjObvZCW4T8d30IxgvA18yWByxmIe6MgWS8RGav4Now>
    <xme:k3YYawUb6criFARiJuuMvouRR-5pqNQqpAai787wZXpXVZIS4D2-_7_gkMcvZr1ta
    yzST6LlgWy0S7wcgGWl2z5KLUYAhGsBIbYti3GWPaqnWnnd1QChWKY>
X-ME-Proxy-Cause: dmFkZTGTGvKXT5llskpu9+++uWaRiaHMh0+hzOKgs917Ia7xhr2i0cWJEcZ3ZJr/Bpjh6P
    u9teW/TBwxGGNeixBK4h/zMf+mFHfVqEQa6MW8Vt2yaeD40xjE06QFQULRwKKMB/SAHLw1
    7iM3WL1UPMuMZMfZbDqaE77V9Bpg4RcANN0MYkcBvokMVaacCafAM+mwV37DAg0JuRijsC
    mMMVcxLfc3WXyMWHTS5aFcNu6pdWSWZvewzR54tELNd8g7CrfnO2UkFx8QbKEGgSMnwHHh
    e2A1wcnjbeQFFKldj0/F8j+o/85psKRwObH0PHeAkuHPPAvEN+ZH8evOzv6Jq+8asH4tPF
    kngsPXHSaQ0C1A5HVxhkcM8HpGB0IXsfdjuJ6BVf9KDSOK88WzbNVGM0uzBVISVCcDwPpj
    /GuBmbt8delw4TGcffqrRzwU5MWVQKo4KLuRPKtja5Sge+LhDeUsGUtgeIP1dUVgLqcXuN
    2MueH8WwMWfk/gwhAx+NeflDHsooeY9FwLBmUo2ePHdv2QHTZdDANvxaSWE3sIuUv4A2mh
    fz8Msmpob7vTNbmkY8yxEASDWsT2EwqMn1PJb872VGNcro1iKyN08EqRj4d6TltHtGFyk9
    i7rDdlkStdlUxlCXxOMSQxWTl+I9m879VBwl2QBF7g5Nle5cq0hw6viNFIbA
X-ME-Proxy: <xmx:k3YYa4uB5kcoT8A-I0mlW_JYNTmJbS2sXA3qKhBurt9Aw6cUT5yDEw>
    <xmx:k3YYa9I5cdmTYopYBKCtfq26-8Zyqvunl46VURwlw8ZPDXHmFtN1_g>
    <xmx:k3YYa5ngXv6p9S9CqRL4CrQBuIsDmNOVIFOrdPw5jCQUcnZfgSruDQ>
    <xmx:k3YYa8lZDSJY0atMECpBYeUkbYJNk-1gooijzuxwZLuaT2XjO8XOgQ>
    <xmx:k3YYa0pAuehluqst61H6p8wOiTZWo8tmZ8-OrDtOyL5uvRO1FjcDwmJ0>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 5434EF60088; Tue,  8 Dec 2026 16:28:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A62GmMU3vmcs
Date: Tue, 08 Dec 2026 16:28:30 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>,
 "Rik van Riel" <riel@surriel.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org
Message-Id: <20261208195337.14861-6-mason@kernel.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
Subject: [PATCH bpf-next v4 5/7] kdb: don't read the parent of a reaped task
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ps99xxyks51k89fbctg97rbhitukqyy9
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8547FC000D
X-Rspamd-Server: rspam07
X-HE-Tag: 1796765333-46148
X-HE-Meta: U2FsdGVkX1/jMgQ2P00+KzqxEmjsHDuCsbY+c1aYKZxmUEnGenKNSDs0yt5T/X4PIEbAD27IDo0vA6wWeqPob7bRJy4+Q+/YLJEKH3+0b8ayeVdYaiy+v1z5CstlpmkNdKlAsugxt3EaM+fFjcz3/AGHuy+UKpyG4gwiuZX5gApMsybEDNfx+lBFJ6o8c95mu6MMpzcdA12O6HELaeV46fOGHXNXdmrRri5S2GB68dOOBF8Jv6G2X1uwc08QUwR341tbeljVSfz2d+nhgMIHtlkvnMyP49lQ9TsWUrb81mLf/u+C60r1tNv45LlPSydGEbRi0c/UuItymQ0DoUk7sMAopDQnB8TckxUQx61N2/xJCG0wOJMUu7ZNSRA6iwBDsy2636/o/abtjYtPvukHmBn16WDBVIgTIZJOKMautVy90emih6adacDbuWPDpCNzsvE2jg0b5Qtg8wTht+GODJJdDSKewcsKszkpz7FFr2h9X5o3mjvV7LdNeKnmc/dDpWMbVR0pbPYptWNfBeVWtQbb9bmx53538iP9UfdqnWSB3UTunYAYVcgKo0SbfBX+LGM+3BB9/uU3IZfEsfkvCFEnVOgPPis8OCvp9uPnILP8Io8jnarVZQ0/OZluMew8XKAJ9CfQIxvsvMhE/PM1wtB42VJdmUH/j0Sk9PNyTqi7PoDzye5J1MhzkwVSM/VM9czZQjMO6OTwA8oahnRBQyWy/IEAcSqjKkLxvYlqsvd4yVD2OdZtwmrSHhd8PJhoxtYMOZowfn27F7TdFSNQGvgbzLCaGdVVrYCoEkcKbJA0dKSkz41BwAPGxX8lQE5iL99ch9gV97YTttOFyzf+3ggq6QhYeVzMwzwobvNJsyOa1lFoB0K+duIqWMlFMzDasYZw/YMISKUxby5H+xAq+U3zIGGd0E6aYdYYDH5tCBmc9tDtrb/jVxAsKDowPLbXKqpyk+YHJpi93m05CdI
 TVAXy39j
 AgkvC56pl1v5eopcpVNxifznZw62PufIkXOw26YZu+B/FQu10Kr1i1X+h1SlpcfLMxZrE8F4SgsmrM9A+YsAQoVD8tW5n1Oky5zoFf2v8G17joUDGkMnkIW8+jT+l9Zs9tLJu0+OcoeCNym7fmhHckq3HMoBRWRVzbFxKiwPCyEDGRYRetncIJSGI8pYODJh5k7DU6W/05t9aM5+i67wpK1Ci4RhFhTCAHpQ/YbZD2nxDsvgDlS7zFCl5zFx49hxTKoZmyBBjNBNj55N6GS44ZOZlYrrMSMpVT4S46LkcFxXQn26OcCwsclgvMmPzST58TtRezh8W+k94fNWjT64xl6tDjmXkHUU9E8X4kIspn5sXCXHdSlAoLTbSujLgOjJrBTKZebLBOtKwam7JGTHoXRDv5PATojsTNNGCB3uSr4RGbJdRFMyo+hcY5c+B+ZSt8Q0rEhPawe0CR/5f1t4qCK9BzSd0HZcpcMoR1sO0YrlLJK4fslDl9JI0DJNmaMZGeNG5CP1h5imkVtekJPlXL4+lfvMCOIdL/vL4QisTtXrv4oO95Pq8084f7juk1j6IN18n
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kdb's ps and bt commands cause a use-after-free if a CPU is still
running a task that has been reaped.

A task that nobody waits for reaps itself in exit_notify(), and runs on
for a while. If its parent exits during that time, the task doesn't get
a new one. kdb_ps1() then reads the PID of a freed parent.

The fix used here is to skip the parent of a task that has been reaped.
This also adds a missing rcu_dereference().

Fixes: 5d5314d6795f ("kdb: core for kgdb back end (1 of 2)")
Reviewed-by: Rik van Riel <riel@surriel.com>
Reviewed-by: Douglas Anderson <dianders@chromium.org>
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/debug/kdb/kdb_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
index 40c332d2179d8..9cffe1837dd67 100644
--- a/kernel/debug/kdb/kdb_main.c
+++ b/kernel/debug/kdb/kdb_main.c
@@ -2197,7 +2197,8 @@ void kdb_ps1(const struct task_struct *p)
 
 	cpu = kdb_process_cpu(p);
 	kdb_printf("0x%px %8d %8d  %d %4d   %c  0x%px %c%s\n",
-		   (void *)p, p->pid, p->parent->pid,
+		   (void *)p, p->pid,
+		   pid_alive(p) ? rcu_dereference(p->parent)->pid : 0,
 		   kdb_task_has_cpu(p), kdb_process_cpu(p),
 		   kdb_task_state_char(p),
 		   (void *)(&p->thread),


