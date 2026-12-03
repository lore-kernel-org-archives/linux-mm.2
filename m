Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D7C6606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 20:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cPccHj1m
Received: by kanga.kvack.org (Postfix)
	id 8959A6B05B9; Thu,  3 Dec 2026 15:43:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8469C6B05BA; Thu,  3 Dec 2026 15:43:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 75EF16B05BB; Thu,  3 Dec 2026 15:43:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4D75F6B05B9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:43:21 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 47253120157
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:43:20 +0000 (UTC)
X-FDA: 85503846960.19.A59C794
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf23.hostedemail.com (Postfix) with ESMTP id 0ED1614000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:43:17 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=cPccHj1m;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf23.hostedemail.com: domain of wqu@suse.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=wqu@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796330598;
	b=6sNw+rJjCL7PCZWVNuCVBdADkbGlyHrHUxcoSyYNPDMHlsOPw0O56kP8gWtc6w98MRY+OY
	pyS6zDIcD8UHRuT5sStxBBgjsqwB/ApXKIoW4YsOToUaj374My9dKpgpKvD2bR7MQeSMsh
	yOY5sq/63eTFlCd1WdovzMlktaqUeiw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796330598;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y1hrgPCCjpS26tvosP5sOVrjFo6Vg2BVZPm1gUNckp4=;
	b=6sLsZs/RTBaJ0uRJK+YIGM5s5qQyLz5HR2jUK9HYdw1OtxNeAhyr/zqK1plXS8g6cnr81p
	b9FlRyP0humlnwqKTKYxKvqXiVFIgTZwIYUGjy6wfH+/drjtZfkdn3t08smbbXmWl4lJFF
	XnZjOQUubmKpEy4cWo0dSmoe0FoRoIg=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=cPccHj1m;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf23.hostedemail.com: domain of wqu@suse.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=wqu@suse.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso1974105e9.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 12:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796330597; x=1796935397; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1hrgPCCjpS26tvosP5sOVrjFo6Vg2BVZPm1gUNckp4=;
        b=cPccHj1mJIUOE+5tyczjRaXKpschYZRQhsDHTO6J12PPmqzkK/DIAO8FTNcjk0eDqa
         5W5L7X7gkdj7f7sOR3mLsAkY/QvmuPoeu/oFce+rI+j4UFwmgYtNBgb4ogWxY/6pegVk
         B+PMVeM0l9CA3Xz2UgM1prpWiLbrtFaxJbiCsogJUsybizvo3sC+2MgsEx6FIw+GYix8
         rdumtlOeERAgUu3ROVO2jX7OLOTrw53kg5606WCR70wSuLiZCkXf3VbVjpIljB/cH9mh
         WKKLLUDlE0AqnMQ/1S/m9q1E6J0ZSanFkzN7hRKi7EmsfYd9Wzp9jACE79pHyYe8Ir7Z
         pzYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796330597; x=1796935397;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1hrgPCCjpS26tvosP5sOVrjFo6Vg2BVZPm1gUNckp4=;
        b=PcHDrnRFVXJuIqX/c8D7IRB/mVw0uo+D0BbO/1tOaPS9PBnuzvCSo9w1sVZjJKR80r
         dyeUrAAMgl4w2HOl7oYKNmx7Ni2vAsIVw4w5Dk4PMYYwqAmVPH+ctkd+SIvBllnTmHdo
         Qoqzyyptd0VfcOoY88q9MEt2kHKms8Z4cyeDsGto98JMBTmBd9mgenJ5PnmXgb3rT+E5
         SZBXh/tunrCBbtU54jn9k+o0j7B2lT2zRV8VSkLwxXJmWj1iGoBjwM9WhpsDqzXF8qc9
         KxH8QYTqC/3QZOY9syf183cz+ZbHwZ32SD5pMUy8XmUMW7z2go+aZZakoNJv+hAeJvzg
         fbZQ==
X-Forwarded-Encrypted: i=1; AL+hErF+544xnOsfShi7TrQq6vdKG5qKUJcAYKRKYsS9H5hCTcLsdPBEItlC/3Bsb3817C/bkZkJamF2pw==@kvack.org
X-Gm-Message-State: APuU4Z9eHmJakO4ctbuW010N83IVQxmpQncRmrYjLQIQ24Apsxk4IRma
	FQKgJdgByzfyUlDCP+yVhvb4Lq/VIz13kgAUPYCn70uIUJX9qOw79ca56BomP5kA23Y=
X-Gm-Gg: AZFdTZecwgL5ywEfFMFsD8JLVWWIfOoqBRlafK9jbmXgJjtNBt7RrnmGw+vb4c1rcS/
	HZYApiNP8zp0JUFDLnNCCMF26ukbwL4z7tduzPx9krtvt6kVWVCEPQn2x1CdTSIRZ3MMTBHcWCC
	7ua1Mg6iKhjHnP5pnsR2YTkyrglJUu/7++CKNrqFAZhd79z6xabPK3mu2K/uzUsRj4kOGoSp89q
	TxtfD3PyZscbhynnv6X9S4ShaggfOJVrUBMU7n+VShu4nKU9Pjk+Neq/klivCOJan6b/i1FiIGd
	yni7C9XxSBOZyRUVtDEjChdILeAMFTnL4mLxdqAQkLIQvi4LTZTZRFGLGfyyMQ+SmFK12KoiK9n
	5cvLy6ScluYNMGpQ9kwcthotmwGsNIalEGHGlruITcm3uEmTJHwlOG7Zcgyeax0o5ouJSyMhg4O
	BNvk4ogC2la4c3sw3tqOW6nhrKZCwJ10OzFJXFm9FKXPqkDukX20ouyLN2vBDCOXhjQxf7Du5Yw
	DfkVwiolpoXHvdto0b4pQ1/fdkuIQSVEf2uvU5ZomfomPVsQnwD7H/hH2HH4bp0Hoch+vUvprvS
	3KEgSxu07XZiTjqYtB4m
X-Received: by 2002:a05:600c:8719:b0:4bb:e402:33ae with SMTP id 5b1f17b1804b1-4bbe40234eamr55215695e9.16.1796330596720;
        Thu, 03 Dec 2026 12:43:16 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm315465ad.13.2026.12.03.12.43.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 12:43:15 -0800 (PST)
Message-ID: <aadde5b8-a825-4046-99fc-985bb1d76511@suse.com>
Date: Fri, 4 Dec 2026 07:13:08 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] btrfs: re-attach folio private when a released folio
 gets dirtied
To: Pedro Falcato <pfalcato@suse.de>, Brahmajit Das <listout@listout.xyz>
Cc: dsterba@suse.com, linux-btrfs@vger.kernel.org, clm@fb.com,
 mason@kernel.org, david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com,
 peterx@redhat.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 syzkaller-bugs@googlegroups.com, Brahmajit Das <bdas@suse.de>,
 syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
References: <20261202041853.4184717-1-listout@listout.xyz>
 <axFtfUuAluTAYLb_@pedro-suse.tail5790ac.ts.net>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <axFtfUuAluTAYLb_@pedro-suse.tail5790ac.ts.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Rspamd-Queue-Id: 0ED1614000D
X-Stat-Signature: eshjhsd4pbqwm65r19wja9gs5usr9e7f
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796330597-897488
X-HE-Meta: U2FsdGVkX19iw4dW+EYUpH5QML2eXdGh2kIwEGkatDMUVP7vXKLT7hdR+9DhzxI+P/t8aDzuSnl5ekRJbYTH+ikiYdtkirqNX92GcZRU1ipZXlqpJ5mgqM9VKr86RKOg7FyCn1JrldTwELIUOTstzn10g8MWKIQmpiYXUspR3ndE5mvYW9OXy8groMPc5n79bzoWudNPwJkV7uBNnl4pBO9P/XX24S/y/Dgj1YuQDyeK05VIGPZ8t8Q99mT1SH2jQBKgZXGoQfYeCIHv2kukHFc3yK3bx+lG84RyHspgN8J2CGPVkSYXUay2tPRkvDGcwbRIUaJHgaFB4KZl/Ox4ovCD68azY9rfiT7aP8CiL6wM+oYKQb/O5u7XmfIuo8VvHkr4Uq4NwYYg0vJutYA73tBxfAhPmTccaWZOGeEoPtI7DBypgrEFSLXV0YrOoB8PZkeH6mDX+mGUmY6OCHhhNuco4N6+XLt4qf7OTYd7EazhfMfYSHAHHZE6icewuPQ+IDkPmivpVEb974a8jsWpQoTLEyHnrWLHMgMJqY1oT2VYg+QfIibED3eig0DLn7K0o384M28Vjed00tMb5/OrHp8wQPX4v3K3Zk2IYrtzmtG6KE4wg2wzwvFwlhfffa67aiZSDO439i7qcVucYMi/4VC85kY6oI6MdGnSd8M93GFDIeZtSttWxt2JH/5B8lpNwYRq3/uXaqG9xMg3M4LQImFVG/aACRE/MItSWWKGu3L3kqHvWn7jfBoGnPsdPdXFN8yxKaZDsKXixNyz1gOQQ28YyJ36orRie9ayFaxrEES/C+XBWuaBmGJVcoq502u6cZ3G09a9QoYwegoR3Y6oW0uslb86Y+ZYfOuZvPjXh2hnMZVrh1ZmtiFYw7T800PksrgGSPHGDSHbOqNsu/9fLg0IY7GS3Lib65DAdpR6E9wYKvEZUkTfSuQnlgAJm2sLeYBsevd5xYR+6nbA6ya
 JImfhX/7
 eBh2L7EzLy+undWxJ+XuRvV0OrdCHHNrmBiaYCV7zmmKcnl9lC3a4ePZCs6YsC+s3GjRuK8kpbSIaQI8Ix/NlCJfYB4ZjK0oOd7Hyk/AGvLHEpgmJK8cw5q6d3jZh1UszvCSOt5PmiWvZSbhLlpN8Lw1MeCV9c63mHThn8341Zf6oDjbf+ju3Y9KrgyFkcZqY15YtGP0XQc1S/EGCPunZEBCrDxcK5KtJJb5GEHV3stPa4WomvmCeVsDTn0VZ9eekWSmxAMYpOYkeA8pbgMSNBNygZ9OpZq51pZ55oj4kIduoY0xEaUfqb3mhlA3NLyRyUgc7799j37DOT/D5FKKoqTPSUOlOCNenBRzHTze2ypgj9EJrZIbZ9qy2kc6sgXzWu1wsT8rpDeljKFqaBI/ILssip1e0v3ofEZpkA9E70V/isLccDYG+H7h32lD3yQjQd+B6YjQW4UlczFfl0bVMypEJEfDUbNhD+ZX7dJMOAKBofHc9oPAYYw/0VlkgTqwSH139LTlURkKwS/uOSvF2Il+Axd6S73+5sCUCp/+K8VYAQEd9YibMEJnH6NhZi3irR7fdZvq8f+CGMjxyQIsgcZKbgFI2lZpxEzaOjZLTej6uHgomcpg7He/5CJDeE4GSssMDk4qpCcv8zbZ4/vc0UJ9r8QfLwyxT9Ld21TtZUNmjAKJW9Cdu/bJtsnDkb6R6GkC8vETalCyOtuLEnd6wuNcAxA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/3 23:58, Pedro Falcato 写道:
[...]
>> When the read completes, the folio is re-dirtied without notifying the
>> fs:
>>
>>    bio_release_pages()
>>      folio_mark_dirty()
>>        btrfs_data_dirty_folio()
>>          filemap_dirty_folio()
> 
> FWIW, this sounds like a variant of
> https://lore.kernel.org/linux-mm/20261119-gup-dirty-what-v1-0-236d69f25c24@suse.de/.
> (which I will respin soon)

One assumption doesn't meet the current code.

 >  - ->dirty_folio() relies on buffers/IFS/etc being attached to the
 >   folios. It _cannot_ attach them itself, as dirty_folio() cannot
 >   block.

Iomap is already attaching it:

iomap_dirty_folio()
   ifs_alloc(inode, folio, 0);
     gfp = GFP_NOFS | __GFP_NOFAIL;
     ifs = kzalloc_flex(..., gfp);

Either it's already a bug, or we won't hit such folio without private 
for the non-sleeping routes.

> 
>>
>> If the folio is beyond EOF by then, btrfs_data_dirty_folio() does not
>> touch any btrfs state, and the next writeback calls folio_invalidate()
>> on a folio without private, triggering the above ASSERT() in the
> 
> ? why is writeback calling folio_invalidate()?

If a folio is beyond EOF, we have no need to write it, thus can go 
invalidating it directly.

Or is there any better solution from the perspective of MM?

Thanks,
Qu

> 
>> bs < folio size case.  If the folio straddles EOF,
>> btrfs_folio_set_fixup_dirty() dereferences the NULL folio private
>> instead.
>>
>> Fix it by re-attaching the folio private in btrfs_data_dirty_folio()
>> if it is missing.  ->dirty_folio() may not block, so use GFP_NOWAIT.
> 
> NAK to this approach. I need to think about folio_invalidate() and its
> interaction with GUP a little harder.
> 


