Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C82EA606A32A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 01:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LIm0LrLA
Received: by kanga.kvack.org (Postfix)
	id D72846B060A; Tue,  1 Dec 2026 20:53:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D23096B0618; Tue,  1 Dec 2026 20:53:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BEB076B0619; Tue,  1 Dec 2026 20:53:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 91BB86B060A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:53:13 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 22B651C0165
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:53:13 +0000 (UTC)
X-FDA: 85497370266.10.579DEA4
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	by imf29.hostedemail.com (Postfix) with ESMTP id 3A44B120006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:53:11 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=LIm0LrLA;
	spf=pass (imf29.hostedemail.com: domain of elkin@google.com designates 209.85.217.53 as permitted sender) smtp.mailfrom=elkin@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796176391;
	b=rpJvyrXF1eqbbPd2jMT+Q4jq/MvxoqcVpdHzCL+F9MpDziTDwfSl/mZMFoe/AwbHRUv6sY
	9gBg9e1NBK+eAE15Fso85jRvS3aGjXa/Z73yPSN+VT9MLK7hE3acLuu7i+Mv1229I9iYcR
	8J3uUHum8fMKueT1CG6pnVUTyTcpxLk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796176391;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hXPAu1aRMQSOgKBERseBWjubY41H2OEnmOVkOzBi0eU=;
	b=KPhm1CbRDRch5JbdtlZQrqqgnogVlc8865S5ZsU/MA45/vrx6Pl3hVr3ovrC/QbkbYfaWH
	fR17V932xZiKMR9Ff3bdPBQ0FeRi4D1hTRSOTyfY9kv9zco6BmylQNV3YGOg4F+gsjHnH3
	4koQQzbJUQG5V81vX6xGTndLX/DYa60=
ARC-Authentication-Results: i=2;
	imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=LIm0LrLA;
	spf=pass (imf29.hostedemail.com: domain of elkin@google.com designates 209.85.217.53 as permitted sender) smtp.mailfrom=elkin@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-78fb1fb9508so9759624137.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 17:53:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796176390; cv=none;
        d=google.com; s=arc-20260327;
        b=SpdA795i67DKMcwlXc0JZ7Dher0rWlrvXqYuFmT0+QcVpMGwIWQSKNmMCxoRaxtNJr
         f91fQ4KKlXX4WnLhC2IMN86fomybe2Tf63uJCQKQNAlvJ65nczB663/+pCgMBgTvwsiW
         DQDPDm5ibxoTqhOfIzKDkt5EgLApqFfXZetfAfT/nbsnWvGIB8uFwwbe1ab3FuFsRsXA
         Lqrnv+NR1yAhiIRmbh4tmsi0uLlzRDDrVB16C7mo5oyGrtr77O6vnfwuNByorC3uRx7a
         Rm5IyoO5YyhD3n1Ulu7AVsnAXqoub/TDQOTPGT0h3detTGSnU0+uMQmtluzMtq4z2JS+
         zawA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hXPAu1aRMQSOgKBERseBWjubY41H2OEnmOVkOzBi0eU=;
        fh=mT0W8LPp90QntUFYGcsZwTLYNhyzE1t6AaC+2SoquMY=;
        b=OL/rvypygKj/lzEmov7IqQep596ps1lM5f0fXqwN1tnGuExS0zFcjn2IRqAg78LbCp
         +Dm+t3AwGVEfU5oAC+Tbxs2bDXViU6mK51bX+6HVdrmdEa1kQaj6noJUQEXH2M5yhfLZ
         unrJle6JOhJymKcgLMCpQggXRb+xrTX4HvF9R+rQuTHBIjCA0RnAGGzaXuoeVoMaEB3w
         hT5yJf7X0PVucjaz9EJjfPaOZgnDBp2s7ArfwN/Sm5+AXfoRXEXt8E/8y3qlldnt3Dit
         19/LYewpwXrQjpa4CWixEgolx2fdrNzjsjm6IJItGp+zCs+f6RBr7wNamSuMVFAkxSZW
         wvSA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796176390; x=1796781190; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hXPAu1aRMQSOgKBERseBWjubY41H2OEnmOVkOzBi0eU=;
        b=LIm0LrLA04sAVRT+MuI6MqfiasyxM3m6ETWO5m55OAupA78+0Iq9zso5xHu46adGiL
         W8WhdFKYdzuVS3tte48gKB5RyT9YoHmrZELCfbvcZYv7W79QBM7jIhIvSXZW3HDelZ7n
         Epzs8U0nHqilCmL4P07iDl4E85ciR3TAAULO6/g5Ir7naXpz7EJaB8Z0dZiON1xOZqTA
         /Tzv5LF5wSsQjLkmXS1UWYwXTlTw7NPfg3CrHFwz9raOZpXXjmBzJ0DWf6KLaycOWRnT
         Q/e3p0ofNzhjZacTCJK1TA29xBq7VfnqmYIOzCj3dRyx+oN2vlNQqMiTW8fg247aVBXf
         cD+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176390; x=1796781190;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hXPAu1aRMQSOgKBERseBWjubY41H2OEnmOVkOzBi0eU=;
        b=W/k0ulM+7353n9OcjxfmAboao69Xss/e2qzaaaVsGig43FYv2T9elJu8Z1XxhPnb+Z
         mXz+AllzAmKGjKHyPUpWBmsNgDKahmH7mtmxJnhjwXaWao5SdZxY8QubU5r56bxETMLb
         8bTddcGA+6U9g5G5/2G9g0i34Mo4nby7beDIaDjPmyMEMyLHzm435G7rsoyJ0c+aXfj8
         YiW8YM2PovH8DOzpdlg7hq6/wOfRgIGhy8um7R19TrJMSxqonz7Nt2/G9QgIXwiWtV/N
         xhVBxRUv/Td3Fb8N5YsdaJiNMTE/9ffLMgF6gb+8bwFPa/uT1aI2AzVn65PvplYSlwyM
         MLLw==
X-Forwarded-Encrypted: i=1; AL+hErHUunFO3YlvLHOCkBna+BWt3kq25zvsPZzxSJnMbAZSLM3xuXTfjdhrGW+ala2/pTuaVqBEntTRGg==@kvack.org
X-Gm-Message-State: APuU4Z+gc5KOWO4xTulIe+VQKcoAwKJoPboqaUOhrhwP/27oBK6QuAJd
	u66xDY6BYzsvVlMPoXma6polTxxmSbILt4fFLb8UiSqMMju9+kB9Xslr10tf8PJhOOlsDxAvVkx
	u2u5oF0bxNS1Dkhx7xCPEpwwZrA1hmj+SrvOcj0yP
X-Gm-Gg: AZFdTZdwD23e7x1/9zB3mImDTmVOpuq0GbJ5HV+kAeJDrFPZ6AB/eBQ8yX+r5nUoDiX
	XM8PkaC//eXuUZ6ohPz7EblTbbqvc3DWZXZapQW6neL98gBYPR7n9v5vDz+9eKp7DmX4JzMkt6z
	AqYJqY063/Nq4u00LDohKuCRFuMstlm9WrgOL7jxZCbfGOpkOLsZJNrZl6vU7DCP/1+TwCTkczO
	rC/5FiFL8rqgVBM733S2YjnTizZ+VrvFg8DzRQZUqHtwhU5AOw+HSwsAG25lLGWvKHmrpHYL98V
	Ks7qz5oWnwaXGylmZxvNZSQX82os0PNUj2nhDmM9rjriO6PqdWxIRA8djwOqk7fySqAOq14jzpE
	/IzzEO6vP4mTl1F5tIHEnEuPo8b+EE5DMkreAs3xSRvk1EhA01DLakHdWrDXg4E7AgtrKyceAhx
	1mkzz+HN0OzXNh
X-Received: by 2002:a05:6102:c09:b0:7cb:91a5:7cb1 with SMTP id
 ada2fe7eead31-7d6dba425f9mr20886400137.39.1796176389733; Tue, 01 Dec 2026
 17:53:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125221911.1425213-1-elkin@google.com> <6afabd96-1888-43d2-9ccb-73ca6702a004@kernel.org>
 <CAC_6YktVNFdtDLsNHgPEy-8_2YfZ42mUsuXJ6OKkm=T7zFnxHg@mail.gmail.com> <53788190-634b-4766-99ea-92f1b54c0964@kernel.org>
In-Reply-To: <53788190-634b-4766-99ea-92f1b54c0964@kernel.org>
From: Elkin Cruz <elkin@google.com>
Date: Tue, 1 Dec 2026 17:52:58 -0800
X-Gm-Features: Aa3M54oDy7ynyiuZlo810zT2C4ts40GNxIXV3C1nWkcnFAoG6DJTzOupXcdZEWA
Message-ID: <CAC_6Yku6CwKcKVzCskXKVtbzLf1nA8-f+OFZEobyBAriugfa9g@mail.gmail.com>
Subject: Re: [PATCH] mm/huge_memory: check VMA end bounds in insert_pmd() and insert_pud()
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3A44B120006
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: q1p1jrh8p6jscdosrwsmjzx3j6zcya7f
X-HE-Tag: 1796176391-993931
X-HE-Meta: U2FsdGVkX19d6YIzO1Xcq1w+UjfFGZErMaNcHRvJxphFZqZjH9i66vHg2iiRMVzPfpdqAfzlrG8sPQZrNdzQYf2LQp+C57+AAPgaq7NKAdHkxVNUJIX/w+VYL8ZXuVSF0e9FmIiyOwg8OnEJyJ0TWXSnCHloHMeJV7o/fgWQTli18LfZ0S8fRAulhX/9XaqFespDtfglrJBI+xSSle3J6tTZphoX+CMhVQxnpO8AZZX+HznXfItbcWCZ2NGZPL9SgLW8QM5/VTrupLwNDiL8+Tg283hlNev0YCeLkLl/UT9Dcr0bF7B1kprJ5/dU58FRgbx0D18NkKYVOd7Y4zkEsa93VSnlTGkYumOB5cVJOCKSRrPC1O8gcUoQeFhgvmJhGiYX1Zzp8arLEl42PoSHa9Nd0BjXSv6j7Lal427HG0esKSqyx2vg8G491vwXlFeHyu4bZekZ5eccfJKrjFjx8J+vKyxuPkHNCfRWmaO92mhurAjx2/4sERDvxcZz0FhbvI6mFzHsLY6PHX4fC29iSY6zkdowh7OK1s3M1AtLHqeDDgejz0Mxx/6IUh+y/OWGdtVdDFirq64d8qHuU28CD2P3gvfgbMZWxc8bu1qYj0F+UFFYRFI21e/9LK3sIOcc76vuQRXE+X761pmUS2kCa45AGJ/MnydScFy3cmUAjFXbobi8GKuDyabc2AVD/kBAs1Wd9Qe30IIbISulG62mCCIoK8fBXKTvuv/Xqus4eaOYuJkbINC2llL1i8jWPn7HbiXYQSj6Ba0XMnjubx1Y07NHvfKniv2fWQ45Bb/VPj1Ql4f7j47ED1ZzQ2oNRCYBgaoddolMRJroiJ+ulC8AVJoJRoOXWwqbueRYPLj3zQspuaNB4G7jkxIwXlgk8KxEdKwpqohlbGTH5+rqCcn1QxFCcOJ4iAgz3plrw7JMnkXZjOnebot5DNSJ9pA0MrCWsyduxHjKUivAsYaMzeO
 ha7kAC5K
 qCYDgxYCPEOkFIQEHCOHOv0uyU9hKt8kQ6ffBqmKggACQecCIyFCK5BuxJ/1S7v+3B8rio1QG24f7QnNEsrYNfXh2SyOaQFNSE6Vfsi5579djAjpHIC1iuLB/An1mC1ES4GURqV+er+YtRb8KMOEz78QZDx7WGwpDkqUh6NvZ/mNKxTzyxtiRWsj7FWf/BMQj6q8raPHPT9mXXUCzPRGvKlOWV0+01WsyA9cXA0rXByQUkqy4xK6nh7C5rLJE+bYbyDvqt23N3em7qU6J7WnC3CFkfM7f5GMqJjLK7tK+J7oce1njWT6AD8mDIb4jeE1bg2XrPpUqezs2IQnaPlNd0W08uqY+HFiEncpLiGXm3NeOmi3bxyswR5gBkEUrqNsJRDusl2Pa7DQPVwYGn0GwxVlIg/1yrTUCYn387KCKwgshRDnqp0zn9s6sat28ADtGsF7Mys+0InGeIRACWxNYDlmWs2YvCWrdmFPvGDz5OWW4WwtL8LREfnLae2opod1IQ1f/VbtSvZPUX3+GAhLEK8SK9A4n7CnvAjaq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 3:23=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:
> For the code here, couldn't we do something like
>
>         if (addr < vma->vm_start ||
>             addr + HPAGE_PMD_SIZE >=3D vma->vm_end )
>
> ... not sure if we'd have to care about overflows.

Sorry for the belated reply.

I have checked with help of an AI agent and they argue that
vma->vm_end is exclusive
(addr + HPAGE_PMD_SIZE =3D=3D vma->vm_end). Thus ">=3D would reject the
last PMD/PUD of every aligned VMA with VM_FAULT_SIGBUS", so it has
to be >.

I can send a new v2 if you want with:

        if (addr < vma->vm_start ||
            addr + HPAGE_PMD_SIZE > vma->vm_end )

Or "addr >=3D vma->vm_end || vma->vm_end - addr < HPAGE_PMD_SIZE"
if you prefer the defensive wraparound fix.

Thanks,
Elkin

