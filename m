Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 363E4606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 21:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=e7z0oRwZ
Received: by kanga.kvack.org (Postfix)
	id 0F6CE6B00EF; Fri,  4 Dec 2026 16:05:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 058EE6B05B1; Fri,  4 Dec 2026 16:05:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DEF156B05B2; Fri,  4 Dec 2026 16:05:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A64CA6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:05:21 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B784B1C3EBC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:05:20 +0000 (UTC)
X-FDA: 85507531200.05.2EAEFF6
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	by imf09.hostedemail.com (Postfix) with ESMTP id 46790140005
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:05:18 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=e7z0oRwZ;
	spf=pass (imf09.hostedemail.com: domain of wqu@suse.com designates 209.85.208.43 as permitted sender) smtp.mailfrom=wqu@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796418318;
	b=61wdh6LFAGp26a+rD7nNpN5GYFYy5jCHEYmcHVhs6iFUp4qOhLCPOfPx67iD2vmkpN6+jc
	KzSkBQU1n/D1AXHYoal12bP8XqhEsdIKGUOJ7QdnYw3YT2bHTJFtB6UdTE5KDIr6koqzD0
	LS5P8PRk8U0STmUsCtZEOArRsToOMjw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796418318;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kHLwXCvEp7YRlUvQfRFECmwscx+lPpJu819oZBFeI3s=;
	b=YWXEzxC4MVWFW1H1EwVFzJf3ZxyDexl/Vfc1KBCJY/KhvM6zUkkd1DJ4hk9jDjRACQvEDo
	l0ScS5g9t3fbZ2c7ay9i5ORETAIvPK9ADYdXNhx49A7JzuuBHKYxz5w7naDI/RtwX3SZB1
	tTeX7kBKdEtL+gtkKSqIGHpfIRrFb4g=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=e7z0oRwZ;
	spf=pass (imf09.hostedemail.com: domain of wqu@suse.com designates 209.85.208.43 as permitted sender) smtp.mailfrom=wqu@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so1474091a12.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 13:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796418317; x=1797023117; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kHLwXCvEp7YRlUvQfRFECmwscx+lPpJu819oZBFeI3s=;
        b=e7z0oRwZEmspeAoPZ7Aub1Qygu2vTlYQtoGpknYresgTyoOWzm4+rDcSQAJdYc+BFB
         pvzbpRubCZSvJNES/ixkgNKoX7tl3+c6B7tCH+HpUjJ2n6baAhoP2QlnMJwRQpZSfsWm
         vmpzaZzCjQVaNi1AqX2qci7ruFtmGfhPkLPYGYZJJJng+NNaE9f3TZFaFs91kTxhaqsO
         cJfVfUkwc4IzY/kVW8ZgDB+d7o9VyzkcI8paaOrrHqw8rN6C1EZvjndGO8l5/tV2kIx3
         yfvOmYkkvbKnOJUsyb7SkBnCc93RfPbvbwQcY2TYiIVQ6WCvAjt9hZrxWklXNSiCf2pB
         zkrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418317; x=1797023117;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kHLwXCvEp7YRlUvQfRFECmwscx+lPpJu819oZBFeI3s=;
        b=zEaF1K+8WUaslDOq4960LnCkeof7l/OSMc+deiGqGbt95Xy7B5hbKPT3SzIcFYYpwN
         DZ7TO4AxMvkL6MNh65SGAkcKdqm468dWhD4za/6MvZPO+IcZZZ1MxrEuMBR5NQ+ZAUQl
         l01dGPOF9TS5UZ+rgspqC5KojHiSd3X092WtNayywTSJQryhkA+1Lwk9/Z3Msp0ln9FB
         Zb/T0fgiB2mBFRP//tTZDmLgkEdrebyyv91t2DRADsJXh8cHy4VwYqm1nE3Vn/JhOZ5k
         T7rnhtU6GVMZrkU9OE133AKA5OKqa+Oh5zqwpP2tnzGppjVzgpIED8U529iWirUThPK3
         8g+w==
X-Forwarded-Encrypted: i=1; AL+hErEYe6vfnXTk4YTR08WeikCrP/+8FUGeESq2E4kQvDUOiJ95QTVH0tE7Kdo4JGyH3eizpBOKLHfjsw==@kvack.org
X-Gm-Message-State: AB4q+uHciPIYnl0dYR4mvLERyHZbmwc4AotPaffM+xoT028wBoGWaHBt
	kQcYaXpcLkjoKdimCCeacjazrU3NHNPe43RsXEhhsmVhf9d8wyxzeFpHDRab4nXacWI=
X-Gm-Gg: AZFdTZcMN99ggYNrkiSr5flNf3Ck5RJQODhQ2gneIhbHyTjUk5U3d7I7DMs9GUdTspK
	ED5MkVGjnas8Z/dGOATG8I7ji7IW6J770SH7Z6utaBBAzVApNyPLzA3Zau+LIVyOMnKkoD2Mh+h
	Oh4WvX/mBqs8We2H+6tDPO1+2vRpVjt967r9XUe3UkNp8B0yvnKm2DWm0bT3XSJtprMAdWwIqAt
	OqCe9JtLUek9RedahAUx3TA2H8Qpcx6fmYj9px41uoY2/cLvMwl8UiXrLWN3XhJC9PaLYUfuGV5
	6loGEGk14jRvu+Bh9Gxzu6am9bMXfzxcfF4XnTRQyTZvWbTVIRVvX4Y+YdGkaFjNitEZ62ih4LO
	XJuCAA6w1K/cAQYYuRjQb0cGAJbXmNjYjG502BxYgMdM+R6vcrZ8mExmZ/CLoDs6xxUOm88lRIH
	qCAg1kgsB5xSOrxqR/ejSNYBE8qozCFOKUOKGl0wm2A+dyo2CjIJw3NmMvXte9ayibAm9JRvqWs
	jik44VJNG2o51pWFXKaGSahZFnOAtEBaXzYpal5iHtW87OKOK4ZKMeSdj72GwMdButCcHygrJ+F
	5mnWhxdEnG2wdRVITnux+v+jBuMqm9jvC89hloaF6w==
X-Received: by 2002:a05:6402:510e:b0:6bc:91a2:2d24 with SMTP id 4fb4d7f45d1cf-6bcc1643a4cmr2793730a12.11.1796418316769;
        Fri, 04 Dec 2026 13:05:16 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b616aebc8csm303108a91.3.2026.12.04.13.05.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 13:05:15 -0800 (PST)
Message-ID: <c2e37660-b33f-4c31-b5cd-268ca20ea167@suse.com>
Date: Sat, 5 Dec 2026 07:35:03 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] btrfs: re-attach folio private when a released folio
 gets dirtied
To: Pedro Falcato <pfalcato@suse.de>
Cc: Brahmajit Das <listout@listout.xyz>, dsterba@suse.com,
 linux-btrfs@vger.kernel.org, clm@fb.com, mason@kernel.org, david@kernel.org,
 jgg@ziepe.ca, jhubbard@nvidia.com, peterx@redhat.com, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com,
 Brahmajit Das <bdas@suse.de>,
 syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com, willy@infradead.org,
 jack@suse.cz, hch@lst.de
References: <20261202041853.4184717-1-listout@listout.xyz>
 <axFtfUuAluTAYLb_@pedro-suse.tail5790ac.ts.net>
 <aadde5b8-a825-4046-99fc-985bb1d76511@suse.com>
 <axKGJtCg4ZrHlqqA@pedro-suse.tail5790ac.ts.net>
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
In-Reply-To: <axKGJtCg4ZrHlqqA@pedro-suse.tail5790ac.ts.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Stat-Signature: xsximf3h95pnndwkmhqdkozgcm44g5km
X-Rspam-User:
X-Rspamd-Queue-Id: 46790140005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796418318-579439
X-HE-Meta: U2FsdGVkX18PoCB7XZddSUquR1gZOzfvDclTqGN6gJGHCQuxCSsJDNcuzXb+S6kV6ST6CGFaYVB9X2mXrsCHN5jhuBstzpek5Cgxub8hteFAQpXkmwQiU5xZ6eHEkK3wVzcgFfZYDDvOFOdIX6qyhBtDi3PHz/uIoXGBOb33rubRQpB0R79oeeszId833GSb2mlw3uuG1qyFudoCK6oP7Rczwb5AZXJ8sXrOoLydVYzWrGh6FFwT6OEchHNQRMo2AsU3X3SiVudiw20glR5aaiVp3wyS6NVc02Iu7OUjoqoCtLlSvaJ1edMUSLWr22XF1C83xnnH4gs7eK8ESZRGNXFsaLdWHRnpu5B/WlLmeDJG0mQHCmDnGEdsaw6rTQ+Vv58ox8CHSVtMdbj4fjFZqmnQ6wZSfOkf6LdBiCyCVgq7Jr94cG1yiMR9mhlJfRi/Ja4qACHub11jD3JN4uAgADG1xqea9ly/ihVhvAMRBbDgtXuILCj+IRQCtyrce5E3s0RcWa3eJSCTZZ3wVDOeBrvQYPsSgxOu0u3TXRjDyLV5Fis38sU6LeSjKchFKmGWIN3T8KCSnsnNYm6jQ90svCpfwAf6tmKLqoAsj8OHVoIK+HCAPKlqQHnZcDn/MqN56stc/Kt5pCGj/GEa0Ksc006fGAqjX2dwizTKICTzLT7Gg+NXjcJ3gR/xQtVVHkjltltDd4Yrp6qHvV3L5ly1x3b6T4KF12WqvBD6rFOsDI0XK92Bcm2RZnF3yc7IFHvVPMVlg3J1KOq7A6948tlqn4iUFWi4j06aPWludwTTMyDdVLg4mtRhV/OT79B5JSOYYcnDOOQ7L6wMvN1/CiCJC7eriCMaiXFYAxvgOTuV8yeKr5mimcFRGUE/iVgNbNScq+nwSnt3+0HD0z9U50RUZp4f/CN3W5fCyiP5PabWOSsGfLatddTOcjHjdNDCcLYNWbOTNS8kRaFjAoeNnZC
 4DBC7ykN
 2z8NkSVLZuhVucRuEOD02i+RWysh7ENORUPAw6J0qe+Ggs+2QZWc/JiPyuklOHA/rO676ewfcQZpSRKiGUGFyk2ZmuRQ0WhDakrP02hO0iqCY2C3MFr/jBSme/ti49QN8Npab1nbRocdlK17vY3b0TJCarl9mDQf57Np2xDjKanB9DR1LkmB/s1/IhLWyVXmaJYTsKrQiOkdPRHZs4VJd9/ae48wqYE+gCrsWvGhsa1gNk9Upxw/vu9IBWnzJvDl3b1sybG1yQihZqI2TnFb4/iKdSBTHm7uyyqhPjrvpL0xtMsqZJ00dHOUgY4vIoEJjiYNpVLqVDF55kO0gsqoFTlRd//baU5aPudTgivor93RdnW7oFb2fxInfdXNXDB1W4ClD6TE9oo6Xk+xPgvYurBCPPy6dzAobC8rh5Xh0ZN1pWa5/BvloVzmWO9IGc5pafMo1/p/R1jEa9sV3pyTaJPzEouRWo166NPuT1WO2HLHhPD9Sc32aIObsYxa2O4xJsf28LVjvpcStWvZ+TZlISrhsNPWjEMqKtz3c7dbmAs39Nh7fXgLsyJNrbNifMneGFrNTdbO/mcAPsLPWEibYReletu3svlGAqM15RpL8Nqi9wqd5fyQ+XL/3wXS5X6itzGdPqZy2HI9zJYXZ7e4GTy3m8r24XABHy1ss8eFXLqMetTnBWDEAB26Hb8n9bALarDgPiM1nCGhjaiV0pfw0dAo5Tg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/4 20:35, Pedro Falcato 写道:
> +CC willy, jack, hch
> 
> On Fri, Dec 04, 2026 at 07:13:08AM +1030, Qu Wenruo wrote:
>>
>>
>> 在 2026/12/3 23:58, Pedro Falcato 写道:
>> [...]
>>>> When the read completes, the folio is re-dirtied without notifying the
>>>> fs:
>>>>
>>>>     bio_release_pages()
>>>>       folio_mark_dirty()
>>>>         btrfs_data_dirty_folio()
>>>>           filemap_dirty_folio()
>>>
>>> FWIW, this sounds like a variant of
>>> https://lore.kernel.org/linux-mm/20261119-gup-dirty-what-v1-0-236d69f25c24@suse.de/.
>>> (which I will respin soon)
>>
>> One assumption doesn't meet the current code.
>>
>>>   - ->dirty_folio() relies on buffers/IFS/etc being attached to the
>>>    folios. It _cannot_ attach them itself, as dirty_folio() cannot
>>>    block.
>>
>> Iomap is already attaching it:
>>
>> iomap_dirty_folio()
>>    ifs_alloc(inode, folio, 0);
>>      gfp = GFP_NOFS | __GFP_NOFAIL;
>>      ifs = kzalloc_flex(..., gfp);
>>
>> Either it's already a bug, or we won't hit such folio without private for
>> the non-sleeping routes.
> 
> This is, strictly speaking, a bug. Per Documentation/filesystems/locking.rst:
> 
> locking rules:
> 	All except dirty_folio and free_folio may block
> 
> I think currently, de facto, it's not very likely to be hit[1]. Mostly because,
> for writenotify filesystems/VMAs, you'll always trip over ->page_mkwrite()
> (marking the folio dirty), and cleaning will always write-protect it before
> clearing the dirty flag off the folio.
> 
> [1] I _think_ there are ways to hit it, if you go down funky folio_cancel_dirty()
> paths.
> 
>>
>>>
>>>>
>>>> If the folio is beyond EOF by then, btrfs_data_dirty_folio() does not
>>>> touch any btrfs state, and the next writeback calls folio_invalidate()
>>>> on a folio without private, triggering the above ASSERT() in the
>>>
>>> ? why is writeback calling folio_invalidate()?
>>
>> If a folio is beyond EOF, we have no need to write it, thus can go
>> invalidating it directly.
> 
> Why would you not rely on truncation itself to invalidate it?

The truncation did try to invalidate the folio, by even removing the 
folio private.

But the folio can not be removed from filemap because it's pinned by the 
direct IO.


Did you mean we just skip the write, and let future truncation to 
invalidate it again?

That also feels a little weird, yes the folio will eventually be 
truncated when evicting the inode, but still doesn't feel so correct.

And this also means, we need to manually copy the invalidating handling 
to release reserved space, just not try to detach the private.


I guess for now, following the not-so-correct iomap behavior is the most 
simple solution from the perspective of fs, but it still leave a pretty 
bad taste.

> 
>>
>> Or is there any better solution from the perspective of MM?
> 
> My understanding is that the truncation logic should correctly handle
> the semantics you want.
> 
> As for the GUP problem, yes, this is yet another issue. It is known.
> ->dirty_folio() implementations cannot assume the memory allocation will
> succeed. And there's no possible fallback to "failure to dirty a folio".
> 
> The real solution (in my series) is to simply not discard this at-will.
> invalidate_folio() seems to be yet another variant of this issue.
> 
> For what it's worth, I observed a similar issue in mm/truncate code. I don't
> know what the correct approach would be. Keep the private around for GUP pins?
> Reject the truncate altogether?
> 
> (I don't think it's possible to do this last option; keeping the private is
> also weird, and I don't see how you can possibly ditch it after the folio is
> orphaned)

I had a not-so-good idea, that will require invalidate_folio() callback 
to be split into two parts:

- invalidate_folio_fs()
   The usual fs specific part.

- invalidate_folio_detach()
   The private detaching part.

The second part is only called after the folio is properly removed from 
the filemap.

So this ensures all folios in the filemap still have their private attached.

But again, I'm not an expert in MM. So this can just be a stupid idea 
and can conflict with other things like large folio splitting.

Thanks,
Qu


