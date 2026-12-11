Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1060606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUL/7ZBw
Received: by kanga.kvack.org (Postfix)
	id 9E6976B0720; Fri, 11 Dec 2026 08:49:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9BE886B0721; Fri, 11 Dec 2026 08:49:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8AD356B0722; Fri, 11 Dec 2026 08:49:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1D7F06B0720
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:49:32 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 308DE1409EE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:49:31 +0000 (UTC)
X-FDA: 85531834542.11.4981FAD
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	by imf17.hostedemail.com (Postfix) with ESMTP id 41B4D4000B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:49:29 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="HUL/7ZBw";
	spf=pass (imf17.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.130 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796996969;
	b=KPN5taceBkgc+BmikHSC96wzqn2zIa4qwSo+nKEE9PyVydpiSxth2MK/IzYqkrFqxxE1gw
	kVILwG83m0MBx5QCiMBjOZ8KagnS4GMBbOHsOdj+3OtdU+FDGkH+mVVvwTb5Ap4ggJosnX
	6hDdbvPsnoRKUVrWKw1OZcZKBkskOks=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796996969;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lgNE8/7SieRvC/9/23D27F+SeIa4lRT2DhvlxdHsW1o=;
	b=BViUa1kl2LOQLgdsmKRL7KjFAoE8tODWg6BuoV1p0JKuxR4a+uwlQllhElTcMyLJUyb322
	59LcRmmU2zw1khd0B+VLjF10dmjkUHh0N6EvJzGqvc7YshI2cOApM5It2wVNrLlINwAQzt
	wtBvb4/j3LmNbp3cuS5xwr6xFCJrSao=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="HUL/7ZBw";
	spf=pass (imf17.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.130 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so247850a91.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996968; x=1797601768; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lgNE8/7SieRvC/9/23D27F+SeIa4lRT2DhvlxdHsW1o=;
        b=HUL/7ZBwJHWSTpalzcRQHpg9+emuDHa+OgmAp+cd+Z5FBZ3X5SFjVBRyJHtKjWhCGU
         V2YE8wINwD1DyHEiMDszD0ZJFaV4GkfO1vgYOYAK5aYpbKAmPEAee2pIXPnEYrIXN8iS
         nhkXJIo5rBPeNiPwwMlirH2pmEgveKyOl+iiTbVQ0eeimZaiM4jbhhzzLqMy5xsIf6l4
         yRK/3h7dsGvqMKvHZ9AolCxIX8LQtxIdd9rZyjbE/cBX8D66OE/Htmp7nwLqaASLveya
         3oNK7p0BO1kTm5t0sQdK7a2KID47ho3XAVxyWOTj50u/Bm3cy6ryI3UkHh53tZNVSW3T
         qNZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996968; x=1797601768;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lgNE8/7SieRvC/9/23D27F+SeIa4lRT2DhvlxdHsW1o=;
        b=h92YnAr0Q/FQPR4YO5J+6qyld199PbT20CK+wiR5+QfledglwFslXn7O5tDLNrP3+p
         woavvk19HyG6xO7OV4yXy7cuCJKiBCEDk7FYm3InJx+2QJYggF1p9wiOJWtMt2olLXg3
         ZRXzlE97JcgX+P5WjXqi3d9Nfye0j/sx3NDkw+ZnStRe5eG9VV97Alw1QglHTCF0LpQP
         StUtvzcRLU8Lg9IONxTxUm9lEQYW1yR/x0mcts7FojwuyYpRfN2mOOlQNbGvWHnjEmct
         3mzaC6QGPFRX425lazWa0136CWGcC004R9G0RLpPRxsCFCSGxtsQwIv9IRKIgAKAYtFE
         rGIA==
X-Forwarded-Encrypted: i=1; AL+hErFOZK41JB4CQDLZwcE+/arxs3fWAhCslyLoN9smNP5YbYf6lh90PyUxmvmijTkFoYYQqtZIR7wiGQ==@kvack.org
X-Gm-Message-State: AB4q+uG9pXVkNJMNCPIcgAVOwCuoSx/xSx7gOzjIRSkFeZU3/zqZ2Lqh
	u7CnMG2kDiGtE/SWB9n/5WW0j6ccAe4VUtgLe4bEGqMZMX0zMLHdrnXfQAjPY91Z/07LAQ==
X-Gm-Gg: AZFdTZfkR8wyzPXBAtS2ABiGEWNRjGW3R7RKSn4U5J/e6QLrQnRcr0KimfDpUV5ooU1
	2reJ5Y9H9rSIclmpFZunuDr6GB3orVSaxXT6hPDAolyhn6/7ycZcjNAr6X0epB9g7zV2CFbhPuq
	lJLn4END0DF1GTzPqJnfk/hjEoD35CNLohncMAuJFCJr+lT9HyWFhnvbjxBHZUdRvVwCxcdIrwg
	XGgOXYD0ZBwAweF/V3yARISbQPyqyS7YMniLN7m5vGDQobMWDBbFyFRbR5fVTOzaHZFlJcj15z7
	sdFBZ48EL53pac1EnHuIAK9Mf0An8z86vm89VGq1iQ7QIDq6ZhWJRf3LDHkwZwP9BNwAVFjNfeN
	KQaiq0Jjr08bg/sEmyE3r6pbrDrjhn6lUbRquoXTQdZbYfFh5M2k7DleKsucapu2yHSyLw3dhL6
	rn6fT7KI//7acFGCuYTi3WLb7ax1oz3oYzYkWrUXsiPZN+J2YdCHkTHSXxwCgPxxj11UlnY7jDc
	0ao+/D5IF3uEUXTW8vbh8AY919LWnjIpJkT/rGymfHcG1ftZapAIPLDMEYp5C9g5AIDsJcraItd
	S6UmQTDp2HuviPXnvsMSjkgIZ7Xrq3Sph3cYrohVxYeJb/n3rZSemZf6xCGS/ojfzVZDZza0ETQ
	IC38K248zr3mhf+NgsPLcggdwpgKjHmTNS/V7jkGV3NfUMNMGROBxdJvRRBiQKg==
X-Received: by 2002:a17:90b:17cb:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3b8ba8772c4mr2390381a91.41.1796996967946;
        Fri, 11 Dec 2026 05:49:27 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d577csm3837636a91.9.2026.12.11.05.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:49:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 4/5] mm/damon/core: fix 32-bit overflow in age
 weighted average
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 20:22:22 +1100
Message-Id: <179698094238.12.516564965339322054.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261211030914.2026084-5-liujinlong176@163.com>
References: <20261211030914.2026084-1-liujinlong176@163.com>
 <20261211030914.2026084-5-liujinlong176@163.com>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 41B4D4000B
X-Rspam-User:
X-Stat-Signature: qsicc55x96gfyjm3cd9yo8hxp1ihw1k9
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796996969-390793
X-HE-Meta: U2FsdGVkX1/I3+p9lqTXo0yzhSXwDVrUc74HQ0pvqVVtSiE3nLFCm7v+mTGNo0H1A1nha/JzpwRPIgStRQP+TOoAr6m/tgLnycOOcRUIJDaXxW8zCKq678O3bYBw8Ve4fbwqmLIddc+ZtozZPlmMWpIoTrp4b2Zxf/9Mt0UpHdyFvR5r5CxQtwdqLuchDszCyYVK4ksJiupLyeSW61vlcWzV0D677PFsllaxYPbZTzVOUpUTDuhZssaV8dAMTVoyhbTGqmx8sFjDKX9OgjbM/VjjiP7d8p+9slKwmuMsg8g/bk+7KIwDM9yjtfNFcx4kjvN7lZSDtngD71r1jqguNub1nDVG58gwycug9aXr5S3yJsM3ddTZ0ix7Kl/xMllNCPoxEVhwZJvuI+e2bCnv73Z5b/EDe5wR2+9dBq9GyAmcD7VcVBynLbP+ngH5GCbzVktOR/z3pvl8w2gTWqO3iCvJFRQ5Rt8ln+HUPjMCkjVTdG0bYWYTeH5TouOeOrc9Gq/HPEBE7LCWdXpoIJy2Xt5T2Eqjx2YVFKN3qoVYb5Jh+tLxhM/LdQIfDf0GizB7JQLV5tQjKJdN2n0kwZNw7KSygxXnZRnmikI+oUmKnSKa79gaWS/K6r6nfhvPYLyZNP20qFdn6jGNhS1J6elqNDOP2LIi2njsJIduZ3mrsq6UoBZAAcsS4axCt5PTQHDc6+7RdQkWwMroWFK3jYr4bsg8YBxDpmFeJbYqScFug4uasOiMRtl8RhFCq/jDbaOtOUGxNYYJzZvUpGZFXvK1LGZjzpsC3BWuJAAabPW+Glh/I+w6OF55T2SieSKqL5kLy8U0kQmn5Wy3k9dVVKiSBVwuFiQS1eKnbDeGCJBj60brqp9xqhOJSILvVMFO7q+OqRsojHvfIzcrm0PMgm+TzqzAa2x6LWOyNVYKccQCP+VMrht9LTcvBbOuD8HjKpPhIY3ff3LqodXKexIoq7f
 sC1k75Ct
 7UfIHng+G6zt6F3ymW5+FF1UPCvnupUlJDxgF/+dw8Ik0xx3NvSQ/fzP58DvbDmjwTVfbSHOlMmG4GNldaOuL05gSCSifR3puqFwYBDEpOFFaqhsrwj7kHKWlU+itHRVnBBL+RSxcrlZlx3pE15+f2RSlbGhhgv01JF8zLRtx0/0wp/d9ctTGSKvDRsx438V1V7XCa2EDXWByfiMfLqP00g2QOQ5iEMBqoow3BD1dmrvdkcIb68xg+VdIF4tD5mTRMIMO7ukYKcSOy8rnNqUCFuOaftVkUjRlq4xwXFhoKC73ubYD/DIo9XiUQGXNQkWFEdAyMunDfSyQGZrEOz1sXU59dKC48XLnp0Khthl9yIsDjb+4BS6JBQuO4tclFozoIXDn8M9aJNkRDb49FLY8ON8Z0sJlIP+aAdm9S5dLxsJ6PjB2yuc8YUHV9RdDWIE58owjM4bCu5I3Z9a8dcP4K4A0TbkRc35T8XAt4K5LGD7CqaqBldo3VWPk3mI7c90I2OQ4q7mjlOrG9zmfZodwoT3G0hQlGeiWF8imkX1piaCs5Cs+gqw619LwTRVsKgRUreJ4yFiIjBF05aeHKqBDuhL27a3wKntW43aBwpf8DBQUbzpFpejXPWhuTOidhjGfTCSJ5sV+8T+9cLcpCPAwwqPHEisDQORH2QHAXjxB6SxnqKAtEd1j37QH+4LmSs9Bh/p1OFlUvulwu0SkOIcARvnOZO9lNY/hD2e8NaJsGT/WHrk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi liujinlong,

On Fri, 11 Dec 2026 11:09:13 +0800 liujinlong176@163.com wrote:

> Use div64_u64() with u64 intermediates for the calculation.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

