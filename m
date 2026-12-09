Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8545C606A330
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 10:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LTWZBNFN
Received: by kanga.kvack.org (Postfix)
	id 1B2FB6B05B0; Wed,  9 Dec 2026 05:58:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 163F76B05B1; Wed,  9 Dec 2026 05:58:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 02FA86B05B2; Wed,  9 Dec 2026 05:58:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8497B6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:58:45 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1A6091C392E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:58:45 +0000 (UTC)
X-FDA: 85524146610.26.B6FB084
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	by imf20.hostedemail.com (Postfix) with ESMTP id 470491C000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:58:43 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LTWZBNFN;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.51 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796813923;
	b=REGezUwES8/kbiug8DQpQshakXTjxrOvrzF2ug+CYlNmmCrzjSb1mMPDObJXg1i8ON89Sm
	VZp0hBVH1Mal6zb/sM8VCzVzlyxI1Ed2QqZYxitrnJXe55NT7MWy93sxeKz+VBKvz+KaIC
	stVb8hnozCJt7o3z6tZvQQPrAeliSH8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796813923;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Wxu1S5CmW3pUG5xgIrE8i1Yr1OmrYZ/oAxWlMdu1mI0=;
	b=fp1waBndwkF/vCVWETlixt+JtWQSsL7Dn99eucVadpzOnZyxmgGA7sFVuGqXpzOhJcp8kN
	CMAz8SR14kvN7bsWjHmFtQqi0h7uwZzKZyh9ehHkFqtO5pleuPUyEZhE0g2NJP+ep9+3PR
	olkc4cCKIHUdkwGIksKW9n++GI70FPE=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LTWZBNFN;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.51 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71c180e6d00so452688eaf.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 02:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796813922; x=1797418722; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wxu1S5CmW3pUG5xgIrE8i1Yr1OmrYZ/oAxWlMdu1mI0=;
        b=LTWZBNFNMKgnQ9atR+0qS4cbqUlyLwtuWxCA5UO/x+5xd2dum2CdtbOyggTlKB568J
         Qm/BesWZaoXdVPNj+kVZDZHooUDzrUOR0yaLc31CCaLPHilxO5Xmhh2E6Kapxis80/QA
         KSUCCNlW0ldV94jkH2NZii36eiVASTdyDYmMnv1DAfVStDpb5rZUyXd36DGtaXs1hBY/
         3jUU9txc6UXdJPvhVNONz3BraT2HCQsBLMtY/ErYl2wl2gbkEM0gA0O3ip/4x66gD8t7
         TiNZ9z1hYXi+cKCqWInKSpXCNzg/MitvnCqjoZ/0q8uG0bthOeDUytMBup783A+wgGET
         43HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813922; x=1797418722;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wxu1S5CmW3pUG5xgIrE8i1Yr1OmrYZ/oAxWlMdu1mI0=;
        b=mICELPYFBCHQAwyIObgH8b9JwzXToLtGqVJPEdJWQAGYm70OHjbeHHmGEaFuUBhKpN
         GI2R/dKVy9gmqvnbBu3jg78AKWS/KZGRghGE3N1CGEq5sJ0XD/oOTHjZQDQnfqhYmDA2
         nnff9sCqfW/FO19lTtok2HyMY6ty6jxXWfp0zI2E6Mnv8CULTpaxthlI2M570dBq72Wx
         ILiwCjeGGlSRzZthUCOUPzczm8212ZK+YYi41IrrWOgixywwBfd1MRhatgPFntE/Z5h/
         usdTMhPS3+I+3xOg0CQDK3HrGmzTn2p9ZIGp7Kt7Ud6X0JyrPQm8wwn6E4/1VA8Yrhdg
         wJ6w==
X-Forwarded-Encrypted: i=1; AL+hErGoChjEctR4yT4Ip5cfYgCKE72jq8zAyRXnQqma3Ns7hmm6EK1LFnDCq4J3HBmGQXx9Wk+1ltDeYw==@kvack.org
X-Gm-Message-State: APuU4Z/euChFkVBu/vTEhzdHJg+4INeFOxmNGa9QU7qivcD1bdIfZIdo
	x4ii8NOgke9C1VCmCVMgWmHtXu3FGGUcbXFyXuwEHLq3Pp0RO9HXql1s
X-Gm-Gg: AZFdTZer3x1UuGN2MuSygjMSK76oNESDWQfKdPWCbH/nzynJ5LcNu24MZ/8XylwVu1z
	BhRi513qZT1sKzA9CIF7uBRl70ULnGECJEue++n/9xPOkcpR2g0psJ5EzLZsDk+qsKee0JRYqTN
	FDBOJJtlcu8VAQMKbSGJAighqMB+ZkkZFHG1lN+ul78s+lts4wfD+Q9Rl08C2WCc9gJDfLmZlZO
	/hmdnvt30jpvjZXYn+5YrIOv5C6OEbIQBD29bFu1bPDspe8sIa5goCaz//qolLILZBQKoYCAdFO
	R6iZyp3uc6IZaR2gP9mkT8E30Homzsm7g6nEVJd2LkDkgyzbCnVKNKQI8BSSK9jzBUi1iLMgb7B
	GaL5EjNXwk5Ii6rE5sBrLVALHgRFEG5ecC9TSjiRYAXLwyeYaXjUwHoSCnhgb4tgm0s5cTHtN2J
	aT3qhGTRApXCO69cD8UPVZaiDebuupC8QoxTPMa4l86uh9fFU82Hb8am71YtfbSTLVCVO0vKLZ5
	VN0jlCCneXnFu2SRmQf8CHJEOh1qyyMLv8zt52cazAdlCG9bglCbtXOs97GRxI+R0WhbC1DYAo8
	HHEAYVwht10V9mBd2m8buPEaDnyHN52wt++O8MNtPDx8pLz35DhPaCPFeg4=
X-Received: by 2002:a05:6820:83d1:10b0:71a:f35e:584c with SMTP id 006d021491bc7-71c29b8b99bmr1104017eaf.43.1796813922008;
        Wed, 09 Dec 2026 02:58:42 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:45::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ab4649fsm2062797eaf.2.2026.12.09.02.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:58:41 -0800 (PST)
Date: Wed, 9 Dec 2026 02:58:40 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] selftests/cgroup: wait for removed cgroups in
 test_kmem_memcg_deletion
Message-ID: <20261209105519.3155944-6-joshua.hahnjy@gmail.com>
References: <cover.1796765403.git.chris@chrisdown.name>
 <1472e6e838629cf2cb1241095d895e772c01fe54.1796765403.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1472e6e838629cf2cb1241095d895e772c01fe54.1796765403.git.chris@chrisdown.name>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: yen8ne7da7haea77pygt8ydiiw5zhic4
X-Rspamd-Queue-Id: 470491C000F
X-HE-Tag: 1796813923-599011
X-HE-Meta: U2FsdGVkX1874+jgXs0LfGy+7Kr9xUPicuuDP9drZwnQTpU0K72ZCFYWkYok3cIWr4mwmNPZ2T7ZcivdK+qgGKeuTNalgJvc24nQDmF2bs48dJewn2KBMu4ssHWdK5UmHUuWJf6sDi3TrOly3IsRGGtzww0Z0zjnsucrQ6zHdFoUVjomrstu/P0E61UEbVhvctMPjiuc8Z3TeWjLJx0CDG6uJjqacWcGo7MNN/Gtz4vVti8o5NHLjJpP+pU87wYKjTQaZ8tO7FI3VXk6HG3hFIh5W6wbjzP8o8DO/Ww7rdWM4MKB2qVX3NO6wcDpCb7t1nlaft/XBbUfFAI7+dWQPHdmVrEUmF1vAP3JbwlXeOlqbYvTex71QaDhsewyIs9WD/TwL1CLPg34uTFc/8uvqI8Ou2zsT+dtJsFdYKarb5WOMbeGteOCBv94PhUcpTAWHTX//RIf1Kt0PnwyWz9ZQXbhl0R2PZz7z91ijvSFRpYfMNWOxzrT7Za1swgLVna4ylLFFmboBTPamER4rjGL1Xsu9MQb5svPm9M+lIBUI8QY3KCbMaZTTc3uKSqW0R7RH7oD365OVGMpFqwF+rartYk6Tq+wYI7m5Jv0xa8JZOSAwSRGlGW5UOuytbceYRVlgTIEZ5VvdL2JiMnc1rt9v95nJ625CGGfDl3YUjGaJCSz4AVSu2Ph2MFTFJ5XzONaRqK+rV94ywBpOZa6t5pczCpgngIWiJ5kgntV+EqfXt3LeAADK7MA/+Dx/eWkQ9jKb/M7ZQIBP8DxiMJufF1oEngN3NYUX+zvJz7CdI2YZjNl0uS6Z7RK/UB2WyzLjaWe7sQ9LDaiGxWDKB9VD0dAzKY2SL0eYZrJU8j05cqDY/gwKg3n+8+ICeYrUE5bzR9SE/bpP1DMuVSdE0BeTtysJxFTQTn2ltWaNzOsgBr5KYRFbD1NU6L50OWX6UEGfzg7rnLy9r3d73nyHdSmjC7
 fxv6wf6z
 Dn6zWHBhhBYgTeV0J/h8PjZmKdZi/ewIVTEiuvwlHTCyayel7/1/ibUo7YnuheFMoWXEFYVXJxy66DSBKumDoUddw1P1dtcoxXk81274/btE0mm3vzaWDO3LGlmeDT6Oj85zI76MwnyrzVmJm2E8la3YMWUgFYeh8YCyh5BhEMe9IMpB9bB/93o6PhqQUd5vq0PVpXDX4T1xGWftNRabA++GJWVq+Xz5RX+8b77947cvkBWUHcuTUVmBcSP+naD/fqohsZVRghiUenGHuTvXmOyur1zu3CAfyZDyAiep2QQCkdvvJIlf2ujPZkO+swDnw4un5Q065j2IcxhD3B4l/JtSW9lB6nnlrhk9Szq5MKEWzcXexR+Kku9nndW0gIb+QCopbu2NXK7u5ROrigbMaPk4n9inIy6J/xt7j51zFcPAYUNDKlOhTNmqZfG9bNyYdidYELXJ/a+dw2v+D4R7mTtl4Ar4A/kXT9kXt/kxbCy0r9Hjwo1BXYYS1evbrMWrDrsLy6bdVJMrgeep+XukQTrJk0oSofOUvhmFqbiM5wOHA8v3njwQIXw8KTbxkg/HpM+iKykNXDYcOSqjgI/+E7A9ilrqVhT4PQ3X1tiOEkXdkxOxaxDBm/8un8/KwrU+5keRG8xO1bGcOuNdUYneSAFUOLmFpaljAgjheLpTfWakbJaUvZFl8N1WIu0BIbXE5jIAEAE2lC+9KpWcVhddrzUe/coYHxynPNWdwMjBNxnioYWbNZkng6RvmwRgupWlaYg3eW7VLpzOQ3nZF7zASZgx5AW/4tuKFH1fdxN6a4A1cqu6jeMkkQtjKJQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 08:10:04PM -0500, Chris Down wrote:
> test_kmem_memcg_deletion removes 100 child cgroups and then expects
> memory.current of their parent to be within 64 pages per CPU of what
> memory.stat adds up to. That allows for the charge that each CPU caches
> for one cgroup. But rmdir() doesn't wait for a cgroup to go offline,
> which is when the charge cached for it is given back, and the last
> children go offline after the test has looked. In a guest with 2 CPUs I
> saw this leave more than 128 pages in multiple runs:
> 
>     not ok 2 test_kmem_memcg_deletion
 
It's always difficult to think of a good amount of time to wait in
userspace to monitor for kernel changes.

> With the rest of this series kmem pages no longer use up the charge that
> the charge stock holds for a cgroup, so even more of it is still there
> when the cgroup is removed. Then it failed quite regularly.
> 
> To fix this let's look again for up to 3 seconds before failing.

But 3 seconds sound good enough for me : -)
You probably already did test for this, but I was wondering if you still
saw any failures at all with this fix, but also with the remainder of
the series (I guess they are kind of competing forces?)

And also no Fixes: maybe makes sense since the problem doesn't seem too
frequent until the remainder of the patches in this series. 

LGTM! Thanks for fixing up the selftests too. Have a great day, Chris!
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> Signed-off-by: Chris Down <chris@chrisdown.name>

