Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6DA5606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 05:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEonfTx8
Received: by kanga.kvack.org (Postfix)
	id 770166B05B0; Wed,  9 Dec 2026 00:40:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 721336B05B1; Wed,  9 Dec 2026 00:40:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 611ED6B05B2; Wed,  9 Dec 2026 00:40:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 377736B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:40:27 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9A1C1C030F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:40:26 +0000 (UTC)
X-FDA: 85523344452.30.ABF0D42
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	by imf01.hostedemail.com (Postfix) with ESMTP id C3A8A40007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:40:24 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LEonfTx8;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of zirajs7@gmail.com designates 209.85.215.182 as permitted sender) smtp.mailfrom=zirajs7@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796794824;
	b=BkWVRGKmwJ3yvbQZdXdNy0gIT+jxgDOplmcnjiqucMZr8+2Zc7/hJOoKYf6wN6XcCUWiBD
	k3s43YMKcWVBvl05p92RNrknvhOpNR09MplmmtaHmS4yxMXqJwV5z+h/FqESg6ItnOMdgC
	GNGYP10CLEfHcaMC5W9+uE0jj3afDVw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796794824;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pYs7UZuUPHlr392GFkC7wsajtFABZpO6PYJDHPvIDA4=;
	b=SbuG/TqkF7+0bXh3g0N5XBvSOD9J+0SIYk/uZTUXuD2iZisaOIhEqPAs68SuxishN0ZOLf
	FFldOc6s8saNAIYIClcOXRc8PT0s9itGCxP9zgRHrdVgZodP3SpAUGawDtrAL7s+aaQEQz
	CX5UPnRrGWPw7+AvkY7x9znJa9LQzgs=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LEonfTx8;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of zirajs7@gmail.com designates 209.85.215.182 as permitted sender) smtp.mailfrom=zirajs7@gmail.com
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso129308a12.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 21:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794824; x=1797399624; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pYs7UZuUPHlr392GFkC7wsajtFABZpO6PYJDHPvIDA4=;
        b=LEonfTx8j5i5ho11kzlFa/uEEn3iORU5j932qQ5rYnn28m6CEF9/RUwBe3ER7MP8JI
         y0Bh7QdZ9duaZHx+wclT7BWDjce+JOJvykuPHmnDzhpRIyf6pOiZ3q5PeIHuF1utBnc4
         5RzslNTnWJpZtqE1k1cfoxNH+jWbL97SDWPKtCRWtY7WxCnlI0PXBZHaMUC53zNg3zel
         7ZJbwYjTbH2nF/YCKr4UZxkLZtFdRG1lY36CCHk1v6dKQb82ySx+xxBqN0vL1w4PIEhd
         AIj06Y7Fytz2f0fqedZq0ivVMJKBpXi7A+tGVClYi7LuTSZAyAwqRGnAq0smizvK1UF7
         g++Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794824; x=1797399624;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pYs7UZuUPHlr392GFkC7wsajtFABZpO6PYJDHPvIDA4=;
        b=GGf3nNVuwqxZrpTY1rfQyKMk6YUfCj1EOyPXRf4De/hy8SPysXnXkeVMLvPhQfl9h1
         +IVj06JoPxGHOo1VCUzQ+W+w9kWIjUnyo25moCCVauijKhORcMMcP16+z4ltKTgWHeA4
         Gk/VF9QVKx5aegf5Owerk0ZMHRgdsFnKOGaTMiwqtbWGVWhlHrKZyxdsaD/gQjJRgadu
         rJAwx50RNNKRmZO2QfUkCDiuGr+mq2DM0aqFzv6UHxaPt0Qff88isi70sR20VXEpC+6z
         JdX24h7DD9YTp34zyRft28bnFNUO94NLHobibncaL5HHZoCjE2dR8EPdSUNOLJGMj1XF
         W1BQ==
X-Forwarded-Encrypted: i=1; AL+hErGGjB7ZzQo3tIWUo4rVUh55excpOjwqg7J9y4QHfaq7BZ9ghvJPZ1ZdFzrnuoBEyyaLZQMN0GwBLA==@kvack.org
X-Gm-Message-State: APuU4Z98gHVT0KNSzhLO4bc/R9607qDRuvklPaoKNXk4hV9cCr/Hk50w
	ort/LlxzQttze1pFbf/1IeOsu0mtzoUdyU3L/IC5mKgNhp4cPr6Xvch8
X-Gm-Gg: AZFdTZfiMn2XVou++DZiqac+uOrlgWSQQSsdzZwsM5Qf4txuvRSmY5+fMkm3VxSQHbT
	AfcR8/ycgaapW1FBD/N37EY9GO4JcoW8EBCypeCszH5kJwAw+q99DghRQVWRetEYt/M1Wf6qxT7
	epComa//4uo4TT+GSRrKFCwSIWtQBl1o+gwRtX8+OUcM8Dy7gTmnwvNNyFnsD1I34OjSpcNtpvT
	1mJqESNLcf9dsL2V3Oc0RTkqnKSxdy97stHc7ghLoYVw8Ak67Ur0ksIhS7+/pUxcGbt1isw+X+s
	YIL7eLBM8Sv0K2AavzhqVnDmbJ2HKdq9DJKd/il7ISREp6ES/Gc93oUlvGIVa9Ufz498DtliO6f
	69Bgypz0Y0NEyCoT52INTAjiPMpcc+X0TcuAZQT643zT83SlfTxQYrXwZbWwwQhb/WvCRGG/VNB
	P0TN+yzb5ALLCRALzGXF/S9VsNpOl0BPz+s24s3p5k00tWB5eEsW98TYqDENY9h2xeU0xga79zT
	TJg9FRbR4okgoqPt1ocRg1UoeTg9IZ9UCY/YsTD49u3YQTwz0qlL3+GI0Fx/5DwLR1hivWUNomq
	Om/oc9Pro5VR5K3+0lbsynn6RQ==
X-Received: by 2002:a05:6a21:4910:b0:3ed:bfd2:7e36 with SMTP id adf61e73a8af0-41c5c8ab207mr1943548637.29.1796794823495;
        Tue, 08 Dec 2026 21:40:23 -0800 (PST)
Received: from srsys-zirajs ([147.46.174.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17479b464sm733478a12.8.2026.12.08.21.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:40:22 -0800 (PST)
Date: Wed, 9 Dec 2026 14:40:18 +0900
From: Junseo Lim <zirajs7@gmail.com>
To: Harry Yoo <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/slub: cap the number of sheaves in each barn
Message-ID: <axjpX7iENU4Dx_6K@srsys-zirajs>
References: <20261208140254.6380-1-zirajs7@gmail.com>
 <axggXZKGbHx-nUXi@thinkstation>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axggXZKGbHx-nUXi@thinkstation>
X-Stat-Signature: ospwcfra4om81888uguuufiqddfzia4s
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C3A8A40007
X-HE-Tag: 1796794824-595146
X-HE-Meta: U2FsdGVkX1/+5JxrjyEuYL4E+W7mwn7JP5kyvQGoh6sFGCLhoULfQuVbEPIce5HDnGp15eJeJcraDJaFokh5nCMIZvMB3iZo5WO6bNLXxmUHoNi8aIq9zHBXs2Dqi5m5YMJpdUJJ25Yx9dyF8fEprpTc/cbgN1dMY8Qwp7d/M8z8mQGPwmI5FDQsF0hrJaVFoOGOvdJHeqnDDlO8VDaqbk2G81LK5k4+R/sm+kQJ1zI+VsQAizlDwfvmB+o2ptsIIBf3735mkKDqLTRdwB52jETb+Gl/koi6rT18zy4f+SotrDq3DsLTnKIpz97Rvj+vFnqMiRBYuKBsnlIbMSfqIom4EDgxIzkw05Sa1ppA/n7EimsPR+7SGLXPSHjvBvKTdmTVFVU2+ATQCpORIdy9X6j9rBKvrpHjPvmkiNZvyNWsYT2R1uR97Nq++ywrntfI5gS3mdWiA1f4v3cbA8snGRMroOOUMV4NLKwYgrMYU97YEegMzQkE18EVnFtGIzxAmMM4ud3DFwuO7VYqreAXR87l+2J6n7NF2tWN5VRZcfH/e1AhqvEQWK3oFlfWgFD1/+RPRbQ/quMxHGa2/N2KPGkj+wNfPimb7p4913EQQ4LN9/X3O6DJemScaOrB95puJeDO+jOCrKwDWIq/qZIsSnBGn/FZyQCr0tHeZXtTcuLe/J9wr4c9rR0JouVRWAOpHIHkjYUivKJH38MYkC4OKr598h3RtsQQ81RhKGhzBT+1y33hjZfYxTHG1hBDp1J9F4bC1bjbMfefHytgtFkGtlo+5SczRFhZC0XngKpzdD4zXScvBKEnGBWFBA5wYSwx2byt+p175sX5I5N2smnqJEoJgcHjHKMZ4inQU558ZMcw3BD1Q9ah70H5o37ZjIisPdb8QibeJd7EAgnK0InkFvSkiclTgrjfWfDNwDVk9D6mcOUNjMkoLCpai05bVYxXCDMP+Qj3Lc9F3bbe8qj
 rP8NXYDr
 nM0oBpFauCur49a08rGWjPAohULiRgbv2kaD6u9uhqHZf3Ez7Lx85XFK45VX9gTqjQlpvZxfb3bKsPEyHMsuimkNgX28vdwA98zIM3WC2v72GCMmQNLzF3ge4bfbhVlgyGG8iLTEEdyp6s48jcCqpIIH/eikP2uFMJjVu9COcECbYvVH/GwT5i8L0tj6P7iMxSiDM1cegHY9exYU6zArLwU8pVo3gsBW7hyXxNgdD98APqU88JWkhfXHEFOEj1ScF7ILQBeJyr33mtACCmkQ4tNISox230bDTrdXp/YEcjOtXnrWG5bkAbIBmTHaDMdLzIQKU2IykKoyetXZJN7r9ik0x1oIJdhtecwVGxNxuVWW4TVsBxOa0yofD+Ds8juITnxmexzo94IIBSOeKjT8iTHtDMwTrslEuW+2TMQoqMKN0fFqHmf9fLKuQpw2KLr4QtY1ZT1pN0SWNo9pT1d4fPQyCTZFYcXDApQfKVtgW19ynK7Fyf/Se3SoKIL6kKp8dQ+RdTlUsIFb1WVeFf34f1zeQaCH8WcxjjP1e9Z1KM7ikDyWt2haqnCDXd7dQo8XcC47nZk0n1ASMkQN/mb90p+X2OBf2pXP9tAdYIGIAnJyin6vkx88+2wkia8GZpHxSTI61TQy+5ihmQbdwMi4F8lil52rwLPITX/tFG1m5oFtMhc0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 04:00:16PM +0000, Harry Yoo wrote:
> Hi Junseo,
> 
> On Tue, Dec 08, 2026 at 11:02:54PM +0900, Junseo Lim wrote:
> > During __pcs_replace_empty_main(), the per-CPU sheaf lock is released
> > while an empty sheaf is refilled. Other tasks can enter the same path
> > and obtain or allocate more sheaves before the first task returns. The
> > recovery paths then put those sheaves into the barn without enforcing an
> > overall limit. Although this recovery path is uncommon, a userspace
> > workload can trigger it repeatedly, causing the barn to grow well beyond
> > its intended limits.
> 
> Can this grow without bound?
> 

It depends on the hardward. From what I've tested, the number of sheaves
kept growing for the server environment, and varied about 70-250 of
sheaves for laptop or desktop.

> > Limit each barn to 20 sheaves, counting its full, empty, and partial
> > sheaves.
> 
> I don't understand why we need this new rule (total # of sheaves <= 20).
> Why enforcing MAX_FULL/EMPTY_SHEAVES isn't enough?
> 

I chose a total limit of MAX_FULL_SHEAVES + MAX_EMPTY_SHEAVES (20) to
preserve the barn’s intended combined capacity. Checking the limits
separately only in the put helpers would miss transfers between lists;
for example, barn_replace_empty_sheaf() can change (nr_empty, nr_full)
from (10, 1) to (11, 0) without changing the total.

But if you mean checking the limits for empty and full sheaves
separately, I can test changing the put-side checks to, for example:

    if (barn->nr_empty < MAX_EMPTY_SHEAVES) {

I would need to rebuild and test this, but I am concerned it could cause
allocation/free churn in the RCU free path.

> > I chose a total limit of 20 rather than 10. With a limit of 10, full
> > sheaves can occupy every slot, leaving no room to retain empty sheaves.
> > In the 10-sheaf experiment, this coincided with substantial allocation
> > and free churn. For example, the counter deltas for the merged 704-byte
> > cache (:0000704) over the measured runs were:
> > 
> >                          sheaf_alloc   sheaf_free
> >   unpatched                         0            0
> >   cap=10                    1,431,768    1,431,768
> >   cap=20 (this patch)               2            0

This is what happened with a total cap of 10. I suspect separate limits
could cause similar churn, although your proposed check would consider
only nr_empty or nr_full, rather than the total barn count.

> > When the barn is full, a newly returned full sheaf replaces an
> > empty one if available; otherwise it is flushed and freed.
> 
> Same here. Why do we need this 'eviction' mechanism to solve the problem?
> 

I should have explained this better in the patch description. And yes,
the eviction is not required to fix the bug but is rather an
optimization to keep the incoming full sheaf instead of an empty sheaf.
If the patch should only focus on discarding excess sheaves, I can
remove that part and discard the incoming full sheaf as well.

> IMHO it's enough for barn_put_full/empty_sheaf() to handle this by
> racily reading nr_empty/nr_full to solve the problem (just like what
> rcu_free_sheaf() does now) or am I missing something?
> 

The problem is that the task can be preempted/migrated after the check,
and other CPUs can pass the same check concurrently. rcu_free_sheaf()
already has the same problem. Allocating user_key_payloads and
RCU-freeing them in bulk causes the barn to overshoot its limits as
well. Checking the limit while explicitly holding barn->lock prevents
overshoot in these paths.

Note that the RCU path was less controllable in my tests than the
__pcs_replace_empty_main() refill path and overshot by about 4-5
sheaves. I haven't investigated the race in the RCU path in depth
yet, though.

Thanks,
Junseo Lim


