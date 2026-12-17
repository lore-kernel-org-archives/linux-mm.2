Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 239CB606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CGCK5nVM
Received: by kanga.kvack.org (Postfix)
	id E78FF6B05D0; Thu, 17 Dec 2026 09:25:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E51586B05D1; Thu, 17 Dec 2026 09:25:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D66AF6B05D2; Thu, 17 Dec 2026 09:25:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5E0616B05D0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:25:48 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DA802120259
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:25:47 +0000 (UTC)
X-FDA: 85553698734.24.4D710A4
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	by imf18.hostedemail.com (Postfix) with ESMTP id D20F31C001E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:25:45 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CGCK5nVM;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf18.hostedemail.com: domain of glider@google.com designates 74.125.82.42 as permitted sender) smtp.mailfrom=glider@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797517546;
	b=vKFz5PlVXFSo7uK7bFrgABy+0q0jZxSIxDIbMHpzrPKib7k7yZ0YakiFUA8DmCMRn+xPGe
	AJhLCIVsMcaIcql605bjms627H4U7Mi7qR6f57t/e8kWCmY0Bp6rUhSw16XhPnacBVCjOE
	qOuqODdAqTxa1lbZZKG5MNvs/0IQwkw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797517545;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J4O5i+VZf1XI6PoiOxnw2vMlmQS7P6p+bvxfOxmH8gE=;
	b=4J+xJt2GvYjnUcBhxavKP1BFtkh/0h6xWQW/TyDuQo+ZQEVJ4gQde6xvGCu2v5SjgDJFoC
	G48E+XgGkRiARps/NPrL/KLesc+cmC0ieZzd2wtKkznpUDpOdfsimRZ7csITzmKO5WsYXq
	OKvrXlMDLqhupnJppwMZ/BGyyHP1MCQ=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CGCK5nVM;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf18.hostedemail.com: domain of glider@google.com designates 74.125.82.42 as permitted sender) smtp.mailfrom=glider@google.com
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b589050416so1029575c88.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:25:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797517544; cv=none;
        d=google.com; s=arc-20260327;
        b=W2HUouwxhL4Orcu385wFQWIPPmWI6X0mYdO5NF0IuXkyFxDXbVsJQQq27qZJhqlq6v
         63dBQo09JNMZ7DeiDmLHZKUFTUDUiQZ+CN13IsQyhj/suhluA+pk2uwEMhuIqIM4iDm2
         4b80PLSeOrYINJkx4Mp1qdSM7+/eHr7R52BR2CIChe+wGSvFqO0aDY7F4Sprd4iUXuW7
         Q62WsHnt9ZQM3KZWdxQWA5W7SqXNsvuYiHsS7FQARyIUoheYyEpJMeD4RiV7oKk5As7k
         Sdicf42ldARR/ibvqyG5Yl+THtFbkO+hy+DDtG+x2n1C5+ppH+6XHplnIxStUpP3HBmZ
         Mt3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J4O5i+VZf1XI6PoiOxnw2vMlmQS7P6p+bvxfOxmH8gE=;
        fh=2y3W7gJJfzsYMYS9t1RkO4ZLY4mfJtE7SdLcbxmkKKU=;
        b=IZcOGbxjSVMvT2zJOMrLt+mQO/E9mxQxnfCSXWB1Pe0WiA9V4tkNCboSQ2rnL02Ydz
         e8IMRrwmCpzoPyMrIrxCJr4FM3rJZ3+LAcLoLVweOlpPdLypMSiGbEeJhQoEjsjZJAQ/
         6wxEQFt80q0qCwGuetQzramMsd3wwRSFZGwDZImQ1zE1MjzCedmIxzffv8dZT4JpdRWN
         C8h7pVgTBFaPJ6CGLXY6asNx1cV3MOIM6LDI0QAwVBuUbpgxwtZpEEwiOyPL+q1D89P9
         F5ghZV+mPq4JS1EH4i+t6c9iD8UxMyx7azm9jYgXDjCbAH+NlCvFvomV3xXfA0XuMOGw
         0TOQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797517544; x=1798122344; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J4O5i+VZf1XI6PoiOxnw2vMlmQS7P6p+bvxfOxmH8gE=;
        b=CGCK5nVM+bqhUJ7IvXjT8R5L8+0+1lWDpzC1PjHwMM0EKFHHBhewSZgmGvdutYVB01
         eQY2uTnrO4xAG1AoQ+5e9mkzhFlVGcP9e9iw5dubZCPQo0ke0n9FzwTr21RxaD9NJTqm
         ewTzjjWs1uvigbAxS1FCNCPJQ8T6AVptOZpquYqDE7RUqhKgKWH1IjJJuLPMBvTJhjHm
         uW5bM7DgPA8PZZRkgIa9EKxPG1KmYV1c+6fHOh1SofhqjlIxhGF66QEKH9LuIZVpwlS/
         Fk+kEyivp5LgUrWFMbjDZfr9UTQOSeOfUYAEY72kwA5ShYPRGnPD7pJ2kM/x8Ftzcc71
         OWbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517544; x=1798122344;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J4O5i+VZf1XI6PoiOxnw2vMlmQS7P6p+bvxfOxmH8gE=;
        b=zH4FeqsGp9o2hCmRXl/kZBcX83rn8bRyuR7Ty5DKf1BwO4wZ0sIy+IKuB9te8qLiZB
         rUmhURPRPiFO2lsh+g4QB5ieschCFQriZZynQplH+cZYOEYVgRwokN6hZeOJALMCDFnV
         ZfKfLpt5kZVzvejyF8UCVh531727CHJlvB5d+leQu6glX/RKt1rPDzWbYirn/HYqMr03
         279G6C3PhkXypRcE2NmjDMxZ5Uxvu6zxnRmHIacr8Sn3G3R9UoJymTFdROp8nZrOm6ID
         iGDUEmS7k+D9Qxz89AfVWoYt68ylDecV4+yuxlC9/AuYIqP7FFfAYvmL59r5EVms4orD
         5joA==
X-Forwarded-Encrypted: i=1; AL+hErExhMLwtxrCSXG+na6SfxeDml96ZLQ7C4GfXGeKWbBsUix5mjV86PlbWpGhitjIGyg/h08OmGjNUQ==@kvack.org
X-Gm-Message-State: AB4q+uEpKAQ3Rgz17EW6KD2XkoehAmLhvJQ0/Vi345awxYg3+UipDF7p
	SOHlLTR5Sv4eCbUSi0NiT2gIy1isXBSwDuIeCAcLJ0XT89mU/a/11L4U/w8feyBoZL/CppOc83P
	u5cC/NCrv39wRCbCY9+VmO1mI2GAUKWqZzPJsftAA
X-Gm-Gg: AZFdTZeDO95QJ2qx2boz1mk77rdGc+3UWfwkd0ab8rbxOljgIhvxr5mvnr4LZysGbsD
	VmmXPEiw+DiZj6t9EMuY2DhPqN2iDXDJLwT9FHkXp09wO9cUmYAPDIxxJNLWZuQs9RTTgdVGhTU
	ac6+1VkvmHG5mi1OT0ULl9UbK2EsLQGWdlQH/aCyvwmI3nThGVL4v5nEqZW/i9GMXoDUPN51w29
	qTXoViAQW3RSvhokrCXsczX0FFvTZ2B/XWFq/nTneSPzGTHrlnlebebfd9WrDcXlCYzYGefjDwN
	P2zcstO9+8AwGzD+JLW454ujcXZOnAyLkpwYVc7/u/MUcXIJh8vgbk78Psy7VoR4elgKIqX35o+
	FNLnKaxF9Wg8cTHgNHBmy2P8IAoUNw7v9fEh7cHlNjAdQe/doqWNI9RLIc1nWCPvUN60O9aBGIP
	lcpiKOzY6pTSNv
X-Received: by 2002:a05:7022:b191:10b0:1b7:7abc:76f9 with SMTP id
 a92af1059eb24-1bc0a6fae60mr1833215c88.12.1797517543679; Thu, 17 Dec 2026
 06:25:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207133807.3175503-1-matt@readmodwrite.com> <20261207133807.3175503-9-matt@readmodwrite.com>
In-Reply-To: <20261207133807.3175503-9-matt@readmodwrite.com>
From: Alexander Potapenko <glider@google.com>
Date: Thu, 17 Dec 2026 15:25:06 +0100
X-Gm-Features: Aa3M54pbsQdKuwk18uYxzwEA1gF6uoSJocRHjFsJi9VNRXSv1DWzjVuap3rShwE
Message-ID: <CAG_fn=X_Y1B9Te8AftBi678xYxFphs+R9xoEXQMWOGdOT2Gi0w@mail.gmail.com>
Subject: Re: [PATCH v5 08/10] stackdepot: Remove stack_depot_fetch()
To: Matt Fleming <matt@readmodwrite.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Oscar Salvador <osalvador@suse.de>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jani Nikula <jani.nikula@intel.com>, Jan Kiszka <jan.kiszka@siemens.com>, 
	Kieran Bingham <kbingham@kernel.org>, Omar Sandoval <osandov@osandov.com>, 
	Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, 
	kernel-team@cloudflare.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: u8ti31ojsw3eafbqyqz4h6i6rq4dbgs1
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D20F31C001E
X-Rspamd-Server: rspam07
X-HE-Tag: 1797517545-84294
X-HE-Meta: U2FsdGVkX1/xuvFVYcxHBOp3cBiVSgpZKGIpEPr1x83+mkR5a63uPMopqYQqXnGgwhmxfB/CREXy+zjAiCktLYB5685mCY5fWMO6gLaVwZvuKq6mOvl2nPVQBxNgi5Xi0Tb+1WHnxx1qjfSKbCkXufpbO+4M3n0kNeH8ZagP34k9mnkQ8oLZQwNYIMt5uH3nh/SFhvy+z4rA/h25nO63fv81NyHtYbZXRq1uvyyZU7ErADH/98pKkg2lMsyiVkdBqp6+NAzt0PAtYIXHEbb86VHvnaetb/mZ4M6MwcB0jMpZe+3Z3XV9nJktJPXbn7+TsmZjvrT4B+fAQIbdpUOyBtEb2RbGK+y1PGamZEHVyn7CjcrFmdSP/gxY5Yr8qoM5AHYaZifWgh39jiHaXFF6ZHFe/X229ZB9lSOt59sd/0wg2HrnGczsRC8fP4reeFiK6M/IPelA53VzhZUIr5PYt5KFaWXgLxBl2NVtK56yGV+qhnFHfkdNH2o5xamCw8Lm2mqQhJwmzPzOyayOkWKRPzaqkSnvzMbFbouI2Bs70hbsvLZ8CpLQdp73+ST0bb6ZGHiSAgMaEZ+dURJpRkaXh0ZNkQXQonOITJReZAHSXDQXhr3vY18fC5I4HwvpKuGIkHo2atJtpbvzJo50fnoA8bMCvffqBscRxBN7wsZxCzpjs8ibj3fU3vjQTYDOWRPo4bL75N1BcsiArE9wW+cdMyqfv/2i0jExVvmzek/u30WKMknMoNt0duGE4m8kZ8MIkQJ6g4OB4MO8876+kTAtUlDfiIbd2jXq5ub+ItsXMmKA5tuqaqXMSlMM2xk4KNWxp1UZxN2OH/ezr6WViMiUpVZwfiwWqtcuhncndfoVVUhphDf1lromHSqIq+secmwgu3aZ5awmErF3IPJN6MH9R1CSKZDjkYYK/+xdPWf0FcaY+Ry0ZC+LagBoH2o84qi7RSHCSec67YgmWvr9e0I
 uG5Z178w
 FWiTWSHco9TMZgVf6bg1YBmlbUYTpqtLJPk0zbaFzYKU7r/g8RaCvyqBBfQHxTHY2M4pEmBdTWAzFek9yKrvK3+fqwZ3xdz4fXJhFatOAovl0lFz55tGNHiWHeUCv5ia1AetVUFTnJmPTAeS8VOtE3f6Xsi7C1jiusPzFYoN+2RdLFioR5Cvw8DFpT3i3aeVtgQADZn9IjDDl9fpSOko6z8dE/mOPYuf3kaCVLMd0p+s8wR5CI7GMbuRG7SA8J7MC8IkfEsWIdi6AeOBvXvyoFXmj39ZMvPsIoBfWK6Lud2tbr0A5lRpnP9U56Z1bIs2lYJ5uVPO+1rx4gqg7emSpqyreo382cS/D13qa7KzQED0m70RAr8Lp9FNe9YG4Kb7GTFj0p+td5w8cT6Ik+rSDoRk+UvxyaH0F0nyLWD37cUM6WvF9TCyxW6NzOVjFan3sM/S2/FrzjTcqPIHR3+QO7aYb6aV7Encr+iF/2sad/eoZUVkxNp598xh/U5JTHrj7RXpiMOMasfKqf4q71whWGygV1gJDTRD14CgCrgtSeqwsqv5Jg9E8LrQ1B9p6leajFleHHrZbWDYxZCBSXUXOQ+R+MmG3JH2THGRE406kU4O8axU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 2:38=E2=80=AFPM Matt Fleming <matt@readmodwrite.com>=
 wrote:
>
> From: Matt Fleming <mfleming@cloudflare.com>
>
> All callers now use stack_depot_fetch_into(), stack_depot_print() or
> stack_depot_snprint(). stack_depot_fetch() hands out a pointer into
> depot storage, which leaks how frames are stored internally by
> stackdepot. This will be undesirable when compressed frame support
> lands in a later patch.

The stackdepot changes look good to me.

>
> Add a KUnit test that stack_depot_snprint() output and return value
> match stack_trace_snprint(), including truncation.

Sashiko's finding below makes sense, please consider fixing it.

>
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>


With that KUnit fix:

Reviewed-by: Alexander Potapenko <glider@google.com>

