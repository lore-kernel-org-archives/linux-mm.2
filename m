Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8AEED606A327
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 02:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tevsqhuz
Received: by kanga.kvack.org (Postfix)
	id 8BEA96B05B6; Sat, 12 Dec 2026 21:22:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8950A6B05B7; Sat, 12 Dec 2026 21:22:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 784696B05B8; Sat, 12 Dec 2026 21:22:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4C01E6B05B6
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 21:22:15 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BDB7FA8B00
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:22:14 +0000 (UTC)
X-FDA: 85537360188.16.DBB30EA
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	by imf24.hostedemail.com (Postfix) with ESMTP id 1ACAA180002
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:22:12 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tevsqhuz;
	spf=pass (imf24.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.176 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797128533;
	b=jscLEeR6a6SXpO8pw+NTJjnpdoiYsq5SebtNwZZw6imN3FHuEMtMgN/0G7fKJkd3AeMg5x
	q7iC+qZRBN+YrqXRhsfVyRtfZDqQlNQTBAD5jjrvEGWprYZitjQf37ioJZ97wSJ8/Bnl2q
	i3Y5hK554WdPlExyONS8om3+7G1g98k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797128533;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=Ro3g6m4EtqMpzY6cwcWP+xZFoCgWs/RzUM6zGFcw5jI=;
	b=Z2WAHTG7WjT1Znj4NcOBLAI1ysZBAdBkmyA5alR4dGMV8brtOlNvb9bpmQXOqVetxzJaDj
	bqTuZ9SaZDwI6D7LL766LgTGHuXpdKov/YYSYJWqya/qX0gxAQa+Iji1wPAgiFpoUJ2CLO
	1dkwjAlO5ucj4JWcn8lR6FwkW3ztMkg=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tevsqhuz;
	spf=pass (imf24.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.176 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3869f03af6aso2328540eec.1
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:22:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128532; x=1797733332; darn=kvack.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Ro3g6m4EtqMpzY6cwcWP+xZFoCgWs/RzUM6zGFcw5jI=;
        b=tevsqhuzXKeXriZwHVMnLZkyFOhHVKfJdMCkc4jWZSn6xdXR3JXtYIGEcOrLMqYL/t
         S+A/NXOJe00I0qu/kdX45xgaKNv7LmeNT7gyWS9wSFU71DGlBvSozLd+yGuZ71VVlMKN
         SwwhRBVF5mQMDwcqjqwAoQnnDtFOQHRdUgscfbaoZSKF0rDEYhK5+w2F+hvNxrqQY3ps
         6PzhyNtf5WPtwf0zw9lJYSC3Y/OcvXNo7RARNeTx4fh8k5ATYlDtjc2xy58rFeZSECxQ
         r3CIG0JlMesi+CR92uNHA3yO4iTAJzR6XY3s9YPNVJrbRA1jBelxv2o4kIGFNncWtDt7
         PrCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128532; x=1797733332;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ro3g6m4EtqMpzY6cwcWP+xZFoCgWs/RzUM6zGFcw5jI=;
        b=CDq+EAn6ESIeiV/uGKFqRskGcbbbSRA3/LsVjSy6M3VvoN+YsKj6IxHxSgX6wqKkEU
         E116DazWGnMy8ys74piD9kCqDcDf7hOgKvN5mK22xOcHzP/XymYLDq0SvGHHJ47/lL/M
         MvNS74KXV5QVhWhKO5LY5lr7AFoH4FWzXtX+59gz+8/t7l9NyaKh9fL5FTQA+wi9sI1N
         XZg6A6uJu7d/42ol4sQS6DjrhoWaVXhkN87hSickG/LG0BmPM4oNe+MbujXNejxvFu5O
         15q9bvVAY0f3D4vSzRo+PU/7KLWCd1MipOcN+3q/NEbImFt8MAQkVpiNQczEIo7f0gIj
         OgEQ==
X-Forwarded-Encrypted: i=1; AL+hErF/UqFFSfYoCeCAJGqbvUMwCDPYbrO6d/lt3zV20MUdQcwLaJC3jekS8LEDvscXrJrvTpZX/dpS7Q==@kvack.org
X-Gm-Message-State: AB4q+uEsw7DShBwakG5aaZHVakxiWfXRSxiQ1IyRfDsNUUdLOrGRphU1
	UA81qRk0cQseYiyU9lG7vyERyN7/8PsD7H174w1bP42QY7IX1NtiQ7sZ
X-Gm-Gg: AZFdTZdtYt+P3c9NfkrhIKpgiBRWE+XTAeH39qpDfGMfUvSXIq3JvdCwknyEAW15/B6
	eCbAIZDzKPX0seUYlFAj/DbUOROVFQ2Jdc5cNGB1i2uvUTa/kjNC/L/96vPdjv5RcXkfpHmVs9/
	L3yWuf7kWg/DdrsQ20ZwN7TLLSDDwx6xwBrZhaId7yFpLIUyaz5URVrqbWIzwIDq+eiGM9M1jKn
	6FZUMrZjo3QHHKeenbMPUF6N5oPEBD7WC5g6dW7HDyz7q1jAycixQnri4OuefCQlCUkVsft94GL
	8CaNAgmFwJJl+aRDZddsUSrKre63Sw+o1g2sCDmP3xNbiEBHEY3RK+LmAY6G8mHDJQWf+BX8LJ1
	mYDrG2dzCl4SdeWOeFxskStYUPmWeCV79htq6RfEfL3CPVW9d46IjOKckezi0EJZjiG+sHKILiv
	QHqxDAef3FbDlAjIo6XSf6zPIClbwTKd30q7YeBItHJ7u2tZCArUln56guRGLJNi5YW7zLFcwi2
	Ac1hvXuK4OmsIyMyhURmYMszKxDHJpR24hiPZc/NMHma7R+IQ+d1S1/S97AMvkqs+z+6saVVsMI
	h6/tPv+UR7vmORq6SF9U4XCnMLc=
X-Received: by 2002:a05:693c:63d0:b0:386:bd8:7abb with SMTP id 5a478bee46e88-389f48c2426mr2450960eec.11.1797128531743;
        Sat, 12 Dec 2026 18:22:11 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm12354022eec.11.2026.12.12.18.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:22:10 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <songmuchun@bytedance.com>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Muchun Song <songmuchun@bytedance.com>, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH v2 4/7] mm/sparse-vmemmap: support PMD mappings spanning sections
In-Reply-To: <20261205032627.4745-5-songmuchun@bytedance.com>
Date: Sun, 13 Dec 2026 07:36:56 +0530
Message-ID: <zeuaszlr.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261205032627.4745-5-songmuchun@bytedance.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 1ACAA180002
X-Rspamd-Server: rspam03
X-Stat-Signature: c86comwnu1uxf8sok6oi596quyxgnuw7
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797128532-694840
X-HE-Meta: U2FsdGVkX19ebEBORXVgTWMt5Tt0lcSW4mQ3l8UtxppQ2vUrDKizlCTAUfRd6kL3b/b1xVe//6rCWfa1WPTd9iMgcCxuSKBP6ulC7C9UV/KnbJW8ZaMPsy2bh27A00v8iIL5m0MFY8v0aJzk30dYkqmRMSHCqnYjj2FSczMaa4DkRpmFmIamLe2/VUMkgAAZrffqez7zVxc7i1uNyz0z6NPYoR/tJpvrNFWXJCyx9dD+99iz2XTokkjIcrOW9p13iJwL9qaQUqlPvKnnOztB4OQgRqlyv3JJ4Ye3Xgp8KaqDsARGIADvAG/0qFFMsRLSs2qvsx05duIagKATVAKzEqVcRd8JH9J7sHaqq/NLnrMwfnEQ3cJsLSQwkj4tVyyKPBdh2SOCegSNf3d4fOoGpq1KqaNvT7I2xS6JAPz5uYZlmdhy4KUQHlZNlJ4h3mcN4dBf7QFTaN8MsdZiSWR8rwPmcEUfKojU1A2U0GCg2aiWi+t05oZ/Scwmd9altA99/3qU+gLqOPDYRJHG5euK6xxzu5ynMIpZw+jPyn9V0SKOmY4tIfSdCFFc2LjCmOhcZtUYkF4+GaHfrO8Oiwviw89IuK2VcjIOyF9fgTw7xy88sar0V5luB4Sc5+jO+HF+t79SmGj2WEpF+yML+VAV3gb83pngcZSRWTOHfwhrB0ET4yUb8P9pI4RRi9vwr4kDJF+HEfcT54vodY50Rj18N/wDDCtMlijCj+eIdiu6D+XwpSLhd8CsBh2s9pN3Jn47w2qQlGGoLilvRdvgP9sF6vq7A+WhbtDTbrDERhFq6lTTQ4e6DOAPUEPfpyCfkTTSkshJDxHRyCHoC27Qwj3CgYxyb0OiwMntqPUHQ9UG74IiIlNXjlGyWOzkJAVZKdIY0f0thp2Mz2eoaUroxguNZdIKomMPAq2e4BRDJKrPDI4qyGTzb3nHIGWLCw/axCb7h5rCV0xvOWKvpt4bSBR
 UVmQKWHj
 A9DSwmJblvreJuJnuZgQdL7yDvlkIKUzLIvzAZ2cpxdTfcS2G+w7/+PA3+XlPTNbqMr9O6IVjrT4TsQJeLXjju8cgFFZakZYpY0lOksTfrfLgVqsZxBUOmIBDMseayfvCv1z/wCYgFSSp8ajU+/yU/TeR636SnB3AaEwbPLmgdUHFk50H1aRMRijfES88Nfz/+zvcXVEFIJAvhOuW/0Xkhcw6miJfPIyYIPy0OiUO+bexlVlboZTWW2h243FcTbsjPDsMlMN+rEhsZkdrIDjHaWnkK+GiBTQnezaL0yDtEhUHh47Z7OSp7ZS85dCkp4vji2GUJuAOIrHvyRIuUAQmKndiKY1PWSY6MRrgb57anbedIKhxUBL4wha5Zd+a+CwQedIqMDMT9U1n4ppdS87jJFDmNC7rE9JRI6L3Przv/d1prX8DHxhD7vzP0RAM2me6goUEkPQeMBTMc/2YkIHIplpAgPD898YFWV771eMboeEP8omTHYcYrClwfZIwF+9UlhStoZ+orLj13sWcvGlMnJOX7uqdkmYEakutGrME7oH54hTpVGs8BBi1KnDGUcbs12h4QoSRJVhIBCI7kJHOe3zzHNhZSnnSGUNYUZqYeIX2NxN/bFspdwGOaBtQXnsKeF7J0Xq3pA3KWChdxltCkHjzF+/6JlZS/A+EKOJpj0lIA4btzFB7iZKe5lZ92ei471MevKuQN6bk1/0GUL3ak7ZIGDFjY/im7/2rSvJkcjL1Q5HLP7fZpTgq4g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Muchun Song <songmuchun@bytedance.com> writes:

> Some architectures can use a PMD-sized vmemmap mapping that covers the
> vmemmap space for more than one sparsemem section.  When such a mapping
> is created for one section, a later HVO-capable section covered by the
> same PMD can find the PMD mapping already populated.
>
> That PMD entry is ordinary vmemmap backing, not an HVO-specific mapping
> for this section.  So mark the section as not HVO-enabled.
>

That is correct. As mentioned previously on powerpc, a 2MB PMD leaf with
64K base pagesize describes 2GB of memory and 128 sections.

So that means if 0-1G is ordinary RAM, it's vmemmap is backed by 1 PMD
leaf and that leaf also holds struct pages for 1G-2G, whether or not
anything is there yet.

So, when the pmem is added 1G-2G which is HVO capable, it would need
individual PTEs (instead of a PMD leaf), in order to share the tail
range. Since that is not possible in this case -hence we need a way to
mark the section as NOT-HVO-ENABLED.

This is the same issue which we fixed earlier on powerpc as described
here[1]. We need this method in generic path as well, to switch powerpc
to use the generic path.

[1]: https://lore.kernel.org/all/97f85592bb78a273be8519e6897e7f9b9bd31469.1793070429.git.ritesh.list@gmail.com/


> An existing PMD mapping can be reused only if it came from ordinary
> vmemmap population for a neighboring section in the same PMD-sized
> vmemmap range.  If the naturally aligned HVO-capable compound page spans
> that whole range, the mapping must have been left behind by an earlier
> removal path, so warn and fail instead.
>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>

LGTM. Feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


