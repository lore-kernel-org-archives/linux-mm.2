Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B7EA606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jB2j2BPw
Received: by kanga.kvack.org (Postfix)
	id 189A96B063A; Wed,  9 Dec 2026 21:36:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 13AA16B063B; Wed,  9 Dec 2026 21:36:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 002996B063C; Wed,  9 Dec 2026 21:36:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D45A66B063A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:36:58 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6C843C0646
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:36:58 +0000 (UTC)
X-FDA: 85526510916.30.DCC5A3E
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	by imf17.hostedemail.com (Postfix) with ESMTP id 822D040007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:36:56 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=jB2j2BPw;
	spf=pass (imf17.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796870216;
	b=lpUYRyNB4yz0If8EiGPohs6Tusr+RqkqHgrPYmddQRBux88j7VMbRcN2ZUnXL2+CjnkK/a
	cMtDc17dNfI6xrJixdZgcAT33voF06xSQlLoymWxM5IpqoUq4nE5026PIJ+TxzNhNcrDMB
	NEmdsHndVkgZEJTgHbMyS3rpQ6BGRpE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796870216;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tEzMgrRd3lIxqGd+AlC0P6xbCwydBeUqFUuuybDcViA=;
	b=h48QDTvEICcv4iAtb2RWs8XmiRw4e5+yp4atVmTcQ4+Wsdklrro397OSiLumUP3CYr1APn
	OC6o0qmdf6//hZNVmCFgrWFjjZcL+DMCJgtHZeO8+Vt3trl19DV4FgGeRgAA1LEYEQGo/Y
	mmmzL1iLi0ZsWXWj+3+14i37IhAEjiE=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=jB2j2BPw;
	spf=pass (imf17.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4d26094beso16144417b3.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 18:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796870215; x=1797475015; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tEzMgrRd3lIxqGd+AlC0P6xbCwydBeUqFUuuybDcViA=;
        b=jB2j2BPwm+fPrrCVeEcwjuqkDADRMEn/w+FX+dz9sxViLsGubhhk0JBKWZb8L28Tsi
         EM7Pj4yllJ2U1OLwaYO5+S6iXs2EdywhkJ8OrlWefgrC/3SNbkyENxTd5M5/qI6bT8R0
         oMN87y1GeV+sfD8CLM80lo+sv6BTe1sAyL8mg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870215; x=1797475015;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tEzMgrRd3lIxqGd+AlC0P6xbCwydBeUqFUuuybDcViA=;
        b=jasWmZ26QCQrHZt12GUPNvHQLYPyWeQKtoHXmRxJNp4J2AbEUDRFl7j9Ee5wIf2c+v
         jHoGE3U6YEhM1lt9LCSm3OGJ/M3f68B6RDJoxzwMigeStNxBCaEt00hrcaJGLf2hOcFP
         fsBls262hnWaCWwaJ00gha038+9urxvjrzi9ZBGWZ56xXE+XabmWgUojhNG5Li9ZvXdz
         b3T2K2q8pz+14ljdpB5MMQu9RZt6hARzeQtcRSYkK3W90cItHfru3j7EfY0OMgBc3sAw
         ztIbJK6SWimhmYqCWc/lxvqMMKbjlJ7rY6RWLXiVAgZ7+xOPx86UhfwILKyiilEgEBHV
         R9gQ==
X-Gm-Message-State: APuU4Z+yu4s8Y1oRFyZFID7qUNSVwrE97oGZRxNTwxCFJvb37ifzGEfn
	jdwzEat2d07484PwlyhmkwrOXsfv9NFtrUXw9ksKTjW+aLa7+5RqSfHIPrwYEpHB5MI=
X-Gm-Gg: AZFdTZdZlvNetgsCSKjxaDKKIbD2gtBl5NS1qwwdsnlg6IuAMpH9Pyfl6y5qBXm9z7X
	MWZ33B4x6wlGj7JoizIjmuSQzS36V/hYNfk7ivs1yCO5Cj0Q1AorMVN3wP91cWeuGri4gGzb2Fh
	x7T35qV0isjpzsw5AEFB77jo98EmYvg2e7W0A5rpcTh3SYP7e8dBiZx+siTJFr5PH11gtb/UqJf
	4SUjXqysDuInQ6Gu0nFnJK21s0fXrswzzsNp32ARyKf4cGYZ6H/GGCb+9t3vhqz0ua3obYO94US
	jkqza77rP+BgBSRcQr5x9zpoleTpi5xehiT48RDhnOpN6gjH03FPYL7XO1QCV+IQTYoeao12CB9
	spPG0KOpSWVmg9MIGHPYrushxirD6dhkDnT/K+HtaBqOPF+04JMR7lZzYi/KezNebNnXQjPRz/c
	PDHxOgRCfm5AZRNJFLp/bA0JZQ54CdzfHl2pYZm15z8RNWGGJ05+PoLVHRDgv7C+Qxt33l0olIn
	57NAJs6qvCXzkgZOOr7Nn/ZAc4KEBdz+canwPB5xGxLcgEriRKqenfTqHKwkgXhcFWBiLGBrk4G
	77b1l3qehjXeEOJbd8mtewRPSUnqz4X7OKSIlq87PGSqHFVJOLgWnRgS/IqBh+H04qYHPH+0qUw
	/4aXkCgMhppvbeD+aZR7yAGfBJiEphMrNeK89CZCLilqlT8fY8ncmPlTKh2RpC7fI+yW9qalsCN
	7Qb76KZY+xxaMwfUQ5L9mfZ8VGcLrrFJ/6ApmZ9RJ9Nvc/rOCNe4ulER4uzqs+Paj7Ztndy9wjW
	C+plKCpfxUL03JdJn4=
X-Received: by 2002:a05:690c:92:b0:8b4:f787:a127 with SMTP id 00721157ae682-8b735bacbecmr22805297b3.69.1796870215534;
        Wed, 09 Dec 2026 18:36:55 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ea58asm18644637b3.37.2026.12.09.18.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:36:54 -0800 (PST)
Date: Wed, 09 Dec 2026 21:36:52 -0500
From: Chris Down <chris@chrisdown.name>
To: Avi Kivity <avi@lists.scylladb.com>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org,
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, David Hildenbrand <david@kernel.org>,
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 Avi Kivity <avi@scylladb.com>
Subject: Re: [PATCH v2 2/2] kho: allow disabling KHO at runtime
In-Reply-To: <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com>
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
 <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com>
Message-ID: <axoQRC56lORtFIO3@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 822D040007
X-Stat-Signature: 3bxagnx6j8s9bd4cg97n33e8mn6gt4oy
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796870216-116228
X-HE-Meta: U2FsdGVkX18mwrWIvg9APBqNlg5/Sqs3J+GrWrQVycNngkV9w+90rRJtwCMBk93mXUanxMHaP8QbyEYrjbDR8gllXeefJHJhtCyIGKyD6LjF9Gb27Kye8BzwG16QAJyXzpi6JtmwlRD72yy0pDEEAI2H8plCy46m5DjWyuIfS2oyTKiMJWLLRXyx1xFaBjHmSaOgLk0APHTqFiSk4uObccFpHOtZfdh8i8PD8zSb1xMs1B4PCk1TvAhwZARUGp8AYVlaj85v3rJUOkWpnK8rfdJrHllTawYSypXYpTyelu4RtC5QDnY+fDDPZRrdwdzpoSSBt/nj7P48tq/pnuKo2qYELlPvS5tglPQIv2vDxeJ6UfE8u9O28J0GmoL9kKotmWlWZ+qy8jIw8rTIhnokF9aOreM/K+K7fHJD5twYqiisc/Hmzn2H349LSoXrgRgLFLp4KdCMNJsoca4kXBcDbLxr7CBl/UJZPk6KkIIQ1sOMf9SDqKlJdznWjV8loN4KFzv8Yw7MCPFYjQGSlpTLKe3fKcX7LiLy6BTt2kYvxMYTrvT3C0Rq4RsSNX2qBf7E0i+K8ZVwoEyT2vVV0hsZMZOgac+dDuQubyibkq5IUmvD7l51VjYYjsLNvf21+lQ0OKGYFsZotyC8jiF1sy/0/3z8arMqW6kScsTTZciD8yS16l92sfeB0Ng4JBjHh9OfIdyoD3/nQajVNWaBP67N2Btnz0/xLCk81XC/WD1qpZKXTdt3XgL8nn2ZC0A7uNIdyRSeulfV3Z1aZkR+B0im5gYw3NpdfvNhq+ByytPzFpL7sJqiHik/t8vI4JK2b8GwbauKTn769kLtKTLdGeKwNuExCWSnVmyQG1HB00kYrxrDVEOMNJmb9QjQQakSowo2i++BZ5/9bDflyz4CuwjC5Y0AQAoYVMWdY6PzSdKhCTXL7z0+7o7cMVYap3UVSjeMDmAc/W+SQAi/THAiS5S
 g2kGhkFg
 7992ElV43J5mjd6en8XS4kzy4WO/7sQ3+xrNP8OgUT4SPYj5yHi4kZGXTsgwGzBPPOxs3YReQaQ+7k2KrpS6bxquthiLK8H24KlKmkCSMFQG6LMxcFyhsjRKIj6uhNrXVKXLfVLw1mre6+ZOOIUuxz7K1Cbv+aRclYKMdw8zfs+LSTtbbQ+QDKHqGTvkT1UlF4kGEbmiGV0TKBH+ATrVM0FZQMemsK+1yMpN4tvdtPRc/TSd7xoLLTBTml/p6J7n/cDbsQchXurBY7etqLvOhJ6ykUYjJMIafdoj7hr5WjgejV2D3pb72REo4FEsUJ/6hQcRV8+11Pz/tF6RNQspyG0wpYv1YhKa9htLcmftxNwk8CMuycSwFIeENxt6nhLLK8TKeTt4wgpzv+vVk4xRwRrMjhEXpJytzlN8nnd7cUMu5a36ZKkZXxBHUxyFcz8lxYdCfjLpIKTwZVCmyY+LPgrYNgZ7TDb9/gWvpSQJn2Ab9483uPs/HJRFi0T20nS175Hjr3+NMDvMK6VSVDmQJqYOE66igY/A0+i6b7gnf5BcBfK/ruEH16a+5xrXxO0jFtfqdUJ0igh7Ppk+pwhMZ5pRlC9SmGnkHFsz5P1SIuLiIHgYEqZ/AYuns6iB9wzQVOgLLPPoyVXKhMOwVzTs4I4EcY33NEzwqBq0O+4Q2ypAGKujOIqRqKNogK/0LGaBw30My
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Avi,

This doesn't apply to the liveupdate tree, since 19640f652acd ("kho: use
acronym for KHO .c files") renamed kexec_handover.c to kho_core.c there.
Could you rebase for v3?

Avi Kivity writes:
>+	for (i = 0; i < cnt; i++) {
>+		unsigned long start = PHYS_PFN(kho_bootmem[i].addr);
>+		unsigned long end = start + PHYS_PFN(kho_bootmem[i].size);
>+
>+		release_cma_pageblocks(start, end);
>+	}

13bc8f5913b1 ("kho: count bootmem in CmaTotal") in that tree adds bootmem
to totalcma_pages, so this needs to take it back out.

>+	if (is_kho_boot()) {
>+		err = -EOPNOTSUPP;
>+		goto out_unlock;
>+	}

While KHO is on, kho_fill_kimage() gives every kexec_file_load() image
the KHO FDT, and kexec-tools uses kexec_file_load() by default. So after
any kexec reboot, this always fails.

d5c7c18635fc ("kho: count bootmem in zoneinfo's cma after a KHO kexec")
already fixes the zone->cma_pages part. It looks like skipping the chunks
that intersect a CMA area would cover the rest, no?

Thanks,

Chris

