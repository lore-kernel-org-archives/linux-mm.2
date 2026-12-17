Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 367B6606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 15:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JwkxKCwA
Received: by kanga.kvack.org (Postfix)
	id 074CF6B05B3; Thu, 17 Dec 2026 10:57:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 025956B05B5; Thu, 17 Dec 2026 10:57:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E7D576B05B6; Thu, 17 Dec 2026 10:57:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C61536B05B3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:57:09 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D80DF160326
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:57:08 +0000 (UTC)
X-FDA: 85553928936.20.D08E237
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	by imf26.hostedemail.com (Postfix) with ESMTP id A4B9E140011
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:57:06 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=JwkxKCwA;
	spf=pass (imf26.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797523027;
	b=1RBnqIw/6PHNvUik//t+Fif8u+I3FHHbi+iVyxmdBAbr661UTRy575gEHadJQSQJm1hHvI
	BTJAQ4H0l2IdubPMzeIJNcz8uFbJ1NmliimVr0OYoyWO0QzCZdeknF/tzUFuXW6LWxNE+r
	1f7mQNQrjdJJOY86/tDuYggdcGY98uk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797523027;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=khjH7nWwV5QydN+teRk5U0fcyUKn++X/9LLHb5OszV4=;
	b=w9T5l1OKYw6WcJS57PqneDaSeRmaDDnNMcB895XAnnBB/vJ/nfpEf6dqd+VT1NyEFu2yA1
	1IQX7OzfIXdvQ7J2jupShP3LF/VsKrvl7kKtnbeye1sm8rZwYF3BxGawJ9AE9AIDzN85dy
	kipb3jSs+LU8G57kdTaK8GINC3fR0qk=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=JwkxKCwA;
	spf=pass (imf26.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so524275f8f.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797523025; x=1798127825; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=khjH7nWwV5QydN+teRk5U0fcyUKn++X/9LLHb5OszV4=;
        b=JwkxKCwAFJUf7yuVO53YK+SFESr8ZEml23uXb6abq0mi2eTfL08Q0/TIehqZm0fF3e
         j0isB78sB7ns1xj8iPIfVt5Yct2zmvpx1neoS6QggARqzL2bvVoodSwjwAxPykZMOpiq
         h+tflHAVg4HoafUPQav7AYiGNOlTW330DxfSKFAM3JQnDoZsREoq//wDhjea0nZf2CNN
         Z2UWghSDKue/JhBMww4iMUXlszJZoVEQfxejIh9Jl6enExnnOGPN/rpmONyc0mP4Dkey
         ETbG4AGcASBUR13h9qascYbUfhaigJGDOekp3Iq+fGAxjATT/hArzcmqcsGFqCEqHyBy
         1tyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523025; x=1798127825;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=khjH7nWwV5QydN+teRk5U0fcyUKn++X/9LLHb5OszV4=;
        b=TCCge3mwiiq9uJdDhyZxMNxh8GDSWrdkPvnzETCyaFRaSVigvMdJ30WG8OqmGd2uXk
         D/3pT2ox5dKzjEoCPmlZxhGLTq7pIwJHo/Y7WEzEHK6xeGmA9CucOx8otQA6SvQemJjL
         DjbuZG6uJ6SV9oJjCLOKED27yyvVOS8VXMn+1VtWEnrRicmhilEv5u3TnzSbFAVr01S+
         6KjmGftksFxA4rd+BHdeiM+XZ6wHm7KU3IV9CVUHhlrZ3WC1cG2wgKLnV49UH6NgLLLt
         xZQICaYL8ZJniLpWqbawwa8Z1TlcA9WajRTHIYs+bzWpOWLVGC/wVSF/ILVO6WO/5zp/
         eCRg==
X-Forwarded-Encrypted: i=1; AL+hErG83opg8zDrEe5lwxYOpqMk1C2UMqL9iUqx/OTvqFOLQoS2Sz4a/6j9P+SI39p5uXaA08+RSPlVFQ==@kvack.org
X-Gm-Message-State: AB4q+uFkqx0kLPqJYUj+bVyHBh+dC+psxHN7MhblFuxj60ZBl+UHJj+Q
	2ptK0LaBNOZt/U5PMdMyGpqx/i8jL+/OGXbbPUm6YfkSpMhK3or9kFw35SFAty4qnIk=
X-Gm-Gg: AZFdTZcs4dap9U56alfAdh43z2P2TQj/m9KKVK8SXWUNsA3JLyfrpZsF1NMv3HR8lW1
	yzTR039ZonNH7DHWUzRqOld3Dza0KpWUA7rnEO1yfe/IJZ0PFg1VqapHgG4UJazQn+NA3emXDbJ
	j9Az/H5NrvQdFieNYZtou1DIl63q0lLgyMpVPl2wDLsVpMmlAvYZIESDMOSUSo4nyg4xL/94bBw
	Ir299EDhpNxOHbvuXLw+YdbErTIULFnWdbJr2Ai4UfIMVKV81T9OXY/nc1PaXk30pW1PuaAbBfF
	9LugQBAztQLAwsxOQ0oMouHUFHEk7M/LhXZSpBKuriHR8dF3xJv1RgrEw96It/pWm2D9agM1aLS
	ajHQyF8pXZtoeIUkGCL7qbUAM1vZ28vHABfyDuPFFprzZZgDn+NvmGVHPK9JmRuX4ZLLxqWfekq
	LbcXcK255V5nm3tHqB4qLDEqqJ6FhPOl4FVh+oIEzt6U/YRJgxZnpBCtdKUq18Q+Sl8zSGzMwK6
	x9sSRm1/h0nNOgUe6KDUTvGo/vDew2JzuFQ7DAhbp0tGUNhqWf6e5zcQ/cFOs5kJf3b/6eHbwz4
	bUt/r3/AOA4SqUOT3yoDrQxh5gZ/tcNrZljzHdbPWj6QbtH7eznii/UgogxiozXP
X-Received: by 2002:a05:600c:e552:b0:4bb:d58e:eaa8 with SMTP id 5b1f17b1804b1-4bd9df4b2dbmr35025795e9.1.1797523024927;
        Thu, 17 Dec 2026 07:57:04 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm213140475e9.1.2026.12.17.07.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:57:04 -0800 (PST)
Date: Thu, 17 Dec 2026 16:57:03 +0100
From: Michal Hocko <mhocko@suse.com>
To: Josef Bacik <josef@bacik.io>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Rientjes <rientjes@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Alexander Mikhalitsyn <alex@amutable.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/oom_kill: don't trace the raw value of a kuid_t
Message-ID: <ayQGT5LGDUO7VD3b@tiehlicka>
References: <20261215-b4-oom-trace-uid-v1-1-848fe92db73e@bacik.io>
 <ayP_t6sx_bRHmOWI@tiehlicka>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayP_t6sx_bRHmOWI@tiehlicka>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A4B9E140011
X-Stat-Signature: omt5iagr936ojiz3tqbtdgp87cdkbn6i
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797523026-941021
X-HE-Meta: U2FsdGVkX1+jL68UMfkgFRZthwCi0DWbMxtRuoGBF1JnF9Zud3KG+2e0mq5z2wOeH/Yapt/+hvBGQitwhg77sEgGbe6fPAEdGbH6Ga/nTmHA2X6ldyKyNxJhHNQ552jEMYNXv9Gp7Q+P5UHp6jRtogRKFli8/OOguFxOx3cA0eJGpJxx/JLmqKN3vqsd6fWXkKGhAM6gjZ+5tIaEim1QOif8KCE0FTu4yz2a+o9cSliOLOQFNO+I4KJTbhkjfD7jkik/nmj0MYutwUecS5Rv+k3Q/14maeNsku4wXtxqwdbs0S5da0Ffs0XodyLtqbWkfPpx2gPghlh+Ix91D5QN99t1PxLx7J026bkrhJvAMNtCjilJDqM1IpoM6AQN7TwerW9Xem8M/i7453EAM4/kA7G0GuuilZ1CFRTqTwthIlSdQFiuGuy9z9pUo7lOC21tIsNUgVc7akKikIPXik2am61cQGCAlQw9X+jAxA+KnhWe6fL+a3NS5yyw0VKR/bpRV0nZtqqg0vr7kKfyOTlRVHZyG3kBaks4jZBilRGSWb2C97/6mvRBCJ61hhN8WlLoZx0YkKGFxSuz3voiQORY3LbmR5KCUWGHVRnLayESs9ass2nPZrog8Qb764QRd32anZpioZQjSrTZMdxfuUztqqNeUYci5jG5WzBR8zaaDKBSiNEMMVV0e6AKWReW8E2GXfQn62Q2b8dvOmgJsJgJv4CghTqdTIlhjUliIL91HC5my8PVhJ2h+dydOm9Nt755JnTaNn0XQEzjnXm9UbAfW16EaZFDnluxB/Wvfd7+O2B1sVkt61dZuqAp2FDWMQlAL5nvrFCclx/enXoGqgB3FhtlRr4rWEgYQqrMoF5CBA2XzRVzdw7+aPlSKVLnO9AKksw5mWqt9b1oazb1EUoRaN7vl1nYnh+ycQwPsJxyhAr2iJ54bEfnP/FhrLyR5H7clukHoi5yqJTJrl3m1Xr
 p+7bJFgo
 tgn1krqWdSZBTnrVZtlbro3aQwHfpc7I6kx4zNvsuQLC4UamrJVktJhy3sZn0/CRobpnJ7bCJ26yfk2HthsfAJmshnEsaJ+K5jA9JpLnw8fpVVv6Pl3OizpJKzY5Mzqy2wo4XcCebsuuDJtEIM/fvdA9mLNdsDHUuLIlp7XgTS1mP156z3kG4EBHeNqQa1yOEOdp043otOrRHPLEdK2Sj0tXYaeV58c3GHWUG8XPWdcxkP2qvYFg4LWCQjybF1qe/d5qgwIiB//Fl9K+KJOY6Ev83wzQDc+snwLPpmEUpQBS+aV0X0U8keudguozNZUnnCpKQlb8eMDD8CBlq3ZedVG8UZgHEHqgvXSuYFVy1ci0taCgqH30YQfdQIGo1HaPNdM5N6DM5f5y+AxoIHs34mdmRY9jKHcWs3QFo9K0ABCerv7/G3J/QolqWHoy5ZO0LwxLeYefEGEnNYEkIy5yuAMOzCJLR6l0AtKgGg/F9WuuIRt2JIMdfbrIrgF36vCx+SHIZFLJfscwJ244u6NLHc6h/zn54ibROL9m6BEa95rGzqJuGBQSJKuZtjX4tJ3gsvg7wiTN5erYhP8SWnuMGw79lsa+QNqCXqrjNVISEB1rtS/YDMzXMo4wwbVQN5Qk/IEFZ7VfFR/Fp9KQD6MXJ3ChvMFJM3uOkNVWXx8xeP0MAkNQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 17-12-26 16:28:58, Michal Hocko wrote:
> On Wed 16-12-26 15:17:53, Josef Bacik wrote:
> > The mark_victim tracepoint has the raw value of a kuid_t, which only
> > happens to be the uid in the initial user namespace.
> > 
> > Use from_kuid() instead, like the rest of the file.  No functional change.
> > 
> > Signed-off-by: Josef Bacik <josef@bacik.io>
> 
> Acked-by: Michal Hocko <mhocko@suse.com>
> Thanks

pushed to mm/memcg.git oom/for-7.5
-- 
Michal Hocko
SUSE Labs

