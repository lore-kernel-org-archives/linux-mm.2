Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2B4F606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmXArxZh
Received: by kanga.kvack.org (Postfix)
	id DE74D6B05BB; Tue, 15 Dec 2026 06:23:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D91136B05BC; Tue, 15 Dec 2026 06:23:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C7FE46B05BD; Tue, 15 Dec 2026 06:23:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9E48B6B05BB
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:23:57 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E357B16069A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:23:56 +0000 (UTC)
X-FDA: 85545982872.09.3DEC4D3
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	by imf07.hostedemail.com (Postfix) with ESMTP id 1D4BE40007
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:23:54 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GmXArxZh;
	spf=pass (imf07.hostedemail.com: domain of adityamerchant08@gmail.com designates 209.85.216.50 as permitted sender) smtp.mailfrom=adityamerchant08@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797333835;
	b=Ng66rr1QwwhrAXMfwiYyUVFzHOGA/hxeNpv5/d3PLF+o2FlzK67TrHXu/6fsi3jsrUUng9
	MXOlehYuWo0vTiswpNCxCJxRpUQ19VF75PZtunKH1FoGbri2nzMPuJMjbmcItN2lGvCZck
	BRJLXeHI3SSgaCCbJlQUPxlbRTh/nuU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797333835;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t/UJTx6W8775mOjSB1UUw9eNsM4RR4gkjMoXlrWt++c=;
	b=itD25lyUf4Ack3wpdJSaPFjkFyVrBLz0MiyYhJrzlC8wQGQyKg3LzXzxbj+TB3S6kfzMqr
	pWYWHyChCqo+i3Q/n0E92RbZ+TZlOZqfgh/t3tC6wncyoPqDsh1TlyJv2bC/9OSwDmXEP7
	tQXY/bUpAW1dsYd5CyrR5/8xAxyf1/w=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GmXArxZh;
	spf=pass (imf07.hostedemail.com: domain of adityamerchant08@gmail.com designates 209.85.216.50 as permitted sender) smtp.mailfrom=adityamerchant08@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so629279a91.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333834; x=1797938634; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t/UJTx6W8775mOjSB1UUw9eNsM4RR4gkjMoXlrWt++c=;
        b=GmXArxZhWG2iWj0FTvJ9n5RvrNPD4wuJ9tZATSDUWs3YQCteaPRxF/86xZs53T2XVF
         Ib4bXX08XAulJkwD5McC9mSA7c3zZhPhG2yQUyOIh2SrE1VwdQmBUxfJmkiaR/m9+Zeb
         QhBc27czuYXu7i1RBhiFv+9aqpO5sddEzi+r9x4R4N6t+i7HQHcQWsLL7zFyzlOm00ni
         gaivaAoOzwb5PFXdjx39rQcc/EWVp9qgzf3hviu5Nthqsz0mqtOU/BQy+AsFayoQ8Ft4
         2HLLJrXv1X63vc+IWg+So070UY4avZnPRx9VTZQG2nWM7WX/kcpCvQcNYTMUiTdYs6bv
         7XUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333834; x=1797938634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t/UJTx6W8775mOjSB1UUw9eNsM4RR4gkjMoXlrWt++c=;
        b=VeIFnAL3uWwKGLpIwZo4Zux0PHue8vjjCo51vVf9iaCrPPeDV2V6I8oaCXlEMpI5HY
         haWCA/NooBBnOZRMutgl/5Pn4P6f6glTCJuQzh0kEpZ87UcnZx08x/ntnDbdtyewLGFa
         Z+htHbM+qwFRz6I04JrfMH9nCY5IhfG57Tn3Iv2CaDkqR3Oxmi9bZEIoEwA1vrvvvaoU
         Pgl7SqdH5EkJQ0PXCEb3UUcW1NCyXEqRKLybyYoPqLAeX0WQ4mHFLG55khX6GVhaLme8
         DU5SgzT3C61YUciTH4298hL4gbe39D/6vaLzkQL5CDk/xo+7rFqhEgHJ+DiFyuiSCQz0
         UHeA==
X-Forwarded-Encrypted: i=1; AL+hErGN/SHs2oGVZNRdfTGFgecEkrbF4lud6x4LXYOCM29d5EpgWSJqmAvfL6gDuVAQ5+giSbl5Z6W8Bg==@kvack.org
X-Gm-Message-State: AB4q+uFLzs3dSQ7C5pZ+dalNWhKy6FDok/jkTZEqw1kaoWd5o7O5q2TZ
	hbkGsxIHJSObl9x/nrzhi1qPoeXA3eUoH1Rca7LbxC5Uh5EKHq1AsDEW
X-Gm-Gg: AZFdTZfSIZSz0xG6vcy8boMkzlqm7F3Sbcd9SwYi6dOI6LAmZzpVhX3LLSBwe15SCe4
	sTFc6FmxgHqZw87OsG1ZBH1dUlz9KDjZE+3hMjPu3hcd8O17D4yORBZSgzjcd4Gph7dzxZNEbyq
	FY4ZMt766O55mVWa7ZYpYchPRYsT8kPY4sOsbdQ/vlWVBFhp9RROaJ0MbQLh1GqZ3oOsiQ/DgBt
	GL+6KH1qv0ZKvNRhLAwfg9s5NKTcswIMfwWBrvUk1f1jxwe0VgOAEtqoJlKLmfGKuQh0xJZettu
	4EPqYz7rniCbri9q0EudBFHyyYdem26+oaEDfgPxz87eTkdt0EfXsotUE9q4Hs0m8FM7jAeUPDl
	pPpNjYL1lrlXyzVI2RyztHbFvxNYFgGsyF2i1/vBYuhVI3j/vun8Q1fzPeZPdjMgaZpaBYUt3m1
	9cSpkF53qbWwCaZjExBqqKlv7WUWj8Q7WDhVQt5AOAMbsEIT819uN4ucTUGmjrTNKA9xo1xpyQz
	vJ3hWqCpeR0P5EaNe27R/rFc2W977PIKINZPjBiMl+33ZnWBQPFeg5Z1hAEcTiRKgWt+N707PZ2
	+0vaCavKfKBHBuhv5xNazEocza3koCWmz9QAD7yQeb46B3t67pXuVUlIknwv21BlX+SLwHWMsQj
	64N4WEAjNYaMjSrDcxUiksP0yMIRMdDYYlyYRKWl491gORvWLn8kEUI1TLXR6A0xmjclw5kTF7q
	F/DFzHYfmmZz0oxeD9tCvd/37GGQ==
X-Received: by 2002:a17:90b:2e0e:b0:3b8:ade5:7aa8 with SMTP id 98e67ed59e1d1-3b931cd9babmr1196890a91.18.1797333833711;
        Tue, 15 Dec 2026 03:23:53 -0800 (PST)
Received: from localhost ([106.222.205.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b926ca34sm14090623a91.1.2026.12.15.03.23.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 03:23:53 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of __page_cache_alloc()
Date: Tue, 15 Dec 2026 16:53:46 +0530
Message-ID: <20261215112346.12098-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <1659c2d1-d80c-46ff-a13c-361ed547d01d@clyso.com>
References: <20261214041917.2370-1-adityamerchant08@gmail.com> <1659c2d1-d80c-46ff-a13c-361ed547d01d@clyso.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1D4BE40007
X-Rspam-User:
X-Stat-Signature: 8wrrp1pfrxyhkiphx3ox5j95tyi8gt3f
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797333834-455985
X-HE-Meta: U2FsdGVkX19H3H8ApGhe31IhfQ3nGXhSFaC+js4mDQNagEEebXpPPZNnxK2nvdjal/WShCOU1YO/aNKRqUK5E0BSfC3rRwWF1igMNMiMELODhiMFrX2iT+exLdiWao0gedQaVVcxvJHh+XuOdbf5ae1dSfg4azGJiUeKMeh4TWLSDHRSrpm3BLS3LlvJCAVgNrnL1qTEUfNzo/Ow2flr9TYd/XqfHuKkKBgfzhGHMmRGbbKSbIraTt30cEfy0/DgNJNdU5GH6YFqGM9LNvB5WbUANqaRSMc7pV4JWTKfGkvy3c9EwBbDi2TKHprbC0bq5kY1Qt/Higo9KhBS155iGiBhmbJxAu0xNsD7kpuz8IpSJVhSoisY6f7WgT8QLRqycU56M0zOntm9kiCa3sRsd4+B5yF2oIwTgA/O47a8rHesHFzSzrD8rrvoGzuxm5+4mX3X3uJESIGZ9aDdk9kGZ4qOM1+N9BcukfpkoXBKFj7kGbCY4hbwXKIbBf2YhhD8enoCHv1NM+v+sxvdE4v9Yf4TsuGoC1759lvOR9i6Wg9/byAwBAS6z8Ztvoc1jMBipZMCWU87VJqq5V9VTL0ltbGhJqoNGd9VzkgZgWmYYzIxkW0EAAQeOgVLeSfzSAZlcALXg9LlXw5VW8PsVGl+yOk3djnfH0K/qruQ6vVhbgd5nQoXTeBZOqG8H1EntYdMIKE7/4lDWxQQ2Yqj4U3yIiSECGLcM9bjiE2lvMYfd3VBY8NopzHlIbSYdoC6v2r4ghLomcC09dUS2XSfMmTVYELeRtMnyU8c9uNsMEN6qWeuiTuJ5dPgLn0UXW2K3/eRBolqatk4AWOxER3M0tsmKf1rJGpPVN9aK+v+aWhg+OjwxUBY2apKMyDc0wRPjBZ/4TsokwnekHujCPoMj3tUOP2+S5187Y+CmORax5JIMT1rIOZvIHWChwTAdqXBWAzZuSjMbA/PjG6zGHYc5Sy
 Wl8Tt1kQ
 5Suq+53Fqv3fIgNLCScomtZOy2mjjhRqOgnH/0vDoqt2GzPmIdvUqG4pw3AzVEczel+e5VSugcGqfbSxMtHdlcsHsuHD/7AoG2/vcTePC//IlXj7Do/2CMP3k/gBMbaQhtvhHV9lJPE3vP1/k1U5s3+pIzT+uEjN6UJSC+rI+3pgfq4okXh2oakZQUCxu+h2kIRdpigRZxBAKYUQaA5VtmHl82VLU24/tCoaKK2XH+evROk7bIK4nhMhNDRsb15+YaE2Clbqi20OyNZ24S/db8sup/vDA0vhuboy4RZsGCbntkgUlHFJes7DnhepiQOayf111rJIlQpL37EHyHQbihoX6GjKXYNxVWnj65R6Wqa4la+lR1Ui4qNqbYFQWF4TvEyTb3azVNWz8k6JMleQV8ZNDlBch5FCJhVwGN3Ysu1TKo5xzzjMm8YNZFEyRj/6hIIw46nieff954TIIpFxch94O60FCLT6rpSFE14jE/2l0zKtx2VdZS8LH4ymfW6JXTLYnswvT1HgBm/EMZ9mWWFuNgX5UiHq3u73S1AKFrp46jyv6sdhHYw95S+jtO82Kh2e1QhxjyKD2Jfz9bzG5hQN1WKwyYVOZI7UuRW5PTG1GZ/JF+JaVR7D3dUrdg+MErVsxSp12B3ZtzCOHo5rq6oRPqXMlZIgBiB2qYEAKmHtSDxnvqw50XaKMLmSBziOejjlg9b4ml61swAM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Xiubo,

Thanks for testing this on CephFS and RBD. Holding the requests open
so you could see the pages in /proc/allocinfo was especially helpful.

> You could drop it in the same patch, but I am fine either way.

Agreed, <linux/pagemap.h> can go. If a v2 is needed, I'll drop it
from patch 1 and carry your Reviewed-by and Tested-by on both patches.

Thanks,
Aditya

