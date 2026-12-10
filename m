Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7240606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 10:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QDsJwtId
Received: by kanga.kvack.org (Postfix)
	id D8C496B076E; Thu, 10 Dec 2026 05:00:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3D2D6B076F; Thu, 10 Dec 2026 05:00:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C52D36B0770; Thu, 10 Dec 2026 05:00:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 96A8A6B076E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:00:39 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C8EED8068A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:00:38 +0000 (UTC)
X-FDA: 85527628956.12.FB38FE8
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	by imf14.hostedemail.com (Postfix) with ESMTP id D8711100013
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:00:36 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QDsJwtId;
	spf=pass (imf14.hostedemail.com: domain of zirajs7@gmail.com designates 209.85.215.176 as permitted sender) smtp.mailfrom=zirajs7@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796896837;
	b=Jm+PJV301q7OQ5m0sjuCcg0Rlewa7o+okPCWvmMQxznVFIgNi1F4105Y5oL6QggHjH807S
	jas/7VMIKaq2WB+MLdjeJrOTamo7RdqaYCxjBvnyMhGnOnyk8VAnqzGaOFtj7yrQohrngQ
	rKhmtPSUjY5nCqo7pWloKYRo3EmnZZI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796896837;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LaEhiWeuG1dL8c58J6/9OPjU8Q1o1htvQJvTyjigbSg=;
	b=K8IhGxYayKUokKFlAYk5RE+tyiIaV4UYc9EqSd+riFucbOZxY6NsXCcXpoEYztrwrn/lWF
	eptdwN9ZT8/SPJ/GbS0DxLPWHyzBbxafqZHVry9tZWsltx9Kk30IRNmMIPbCq9lHBYs7AT
	dKTqCDn/C6XyUU7Bx5O/UtA/lN6mAgw=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QDsJwtId;
	spf=pass (imf14.hostedemail.com: domain of zirajs7@gmail.com designates 209.85.215.176 as permitted sender) smtp.mailfrom=zirajs7@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce13249fff8so406135a12.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796896836; x=1797501636; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LaEhiWeuG1dL8c58J6/9OPjU8Q1o1htvQJvTyjigbSg=;
        b=QDsJwtIdgZ3rU5DzkDGNl9rnBVnEkoTutAZiWkNvuyy7RJNZ84qzP0B5/vDLtRN1Ur
         kmeAUYFFmn/8Hgs0podpeDgDh1FXyPf9G1aOt2Nx5/1GqKiMXj80GJrR+Y2D+HtluS5T
         5fCpWpUuqmpW4myzyNGAhjxU5aVDBnGJvTZh+ypojbBX7f5u2qmY/740mYOpdxZ5r1gV
         sI5m4G/KAmNxr+ebTwG6C503PzRa7UVRB4d27vDzoH4hvJZpqAtjUnjBpI/waKIH6yzt
         vfhSkwo6seRFeyAFLPwmSomE3EZlrZ54ekhxNHmTrLi7xzJhgbL9ZOlLC13x920RbgWm
         AGRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896836; x=1797501636;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LaEhiWeuG1dL8c58J6/9OPjU8Q1o1htvQJvTyjigbSg=;
        b=1vLI5ZcizpFBUexDN4oT8o7qLP/TGBxra7VioKv0WFRnhLcBUqAEF/9QfkXNMcXFH4
         8euQ7fabEJBOtOGD13Tl7gA4KcYKPqPs1OOcX5tr2GbsoCrZBDB2saoqqmE86qnlgCXW
         7d9XSBPYmNMXwMDR/YGFwAZN87I4gVxzksaW4TpaKLYWkvDG/in6faJt1FZaIj+LWFTn
         uRcMXFqvnqoh+e5Pi+LNf8eMXCOOuv1sP5SdGCEXMPzRzPuq9p1M3d9o5vC6l7PcdYvH
         QL0nzqaeCKKga7JuDAMpMfHCxN3iTL7vN/0nSNYRVGOhCis5/eJ7ofiP2xZR+5htGsCu
         PV2A==
X-Forwarded-Encrypted: i=1; AL+hErGE2Z51qHfh47IFRqCel9mLTCMU7tHJ0Al2OIdwqS79suzVMAm2J4dZ5ROjjjbXwFZyESjPR4xiWA==@kvack.org
X-Gm-Message-State: APuU4Z94zTl2r5JUtuSfmV7zclHkTls6EJAO6aCh7/P2eapfC8bvbmXS
	PFBfuaaVqZS3WUUHKTWWyYOsoZ7kJqquBlCfR8GOIQs/5aTXwIBBuYMv
X-Gm-Gg: AZFdTZdZNXrHqal30jNd0fWZLed0hGzNc06DXcKuxmzG+No8ZPWg+mSpUkveJb/awHp
	3rwNJOmyXI1gtILC2UtTnklb/E7A7w9gk6C1aU0jTI7i7RH+M9kG77c7VOwjWVvsvd3GmQIsybH
	mZhSSHaTMaC5KXB8rgnoTWU3sMzWidhC408OGQqlqxDGud8t196Ld1dIFAjekl8kytL9xnCTPHT
	WD5h1kUDliRvGjjZFcLugzj+r19z9aERhEwjAzgKjnKx/Arqbq+uOxUY1YnAOOEggSJwWCYmY6t
	QKWPTXFUoYWdinZ7tNgyNVcmdHTxX0n51pELl5tX8bxfez+vAVAWgBcymdCyX+rSIKLmr/Pq7ui
	IW9jA3j3wjYNGCLzIlOrslYb07SW5qckjZJVEFerhUlwrvwb4O4biUSMBExdYSzVTZKib0o8nvA
	YHlOzAYmX8yeKMZgyWiuj/4fPnh2twBivUesrWI4N6PzMMJInKwUA1rzYxbsLI89mtsVZUAtu2u
	gWwzBcH3gE2m+xIYI+uMcqVFugxOz2vttBUxngC+WmYTuYFhSRXRBp5enxt7Y+zqtiUz7x84mem
	H3EFt64mwjrTBJO4O/+ec3eMVwo=
X-Received: by 2002:a05:6a20:e212:b0:3e1:4fbc:5ce9 with SMTP id adf61e73a8af0-41db0bdc328mr1772365637.20.1796896835361;
        Thu, 10 Dec 2026 02:00:35 -0800 (PST)
Received: from srsys-zirajs ([147.46.174.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17473fde5sm3237593a12.21.2026.12.10.02.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:00:34 -0800 (PST)
Date: Thu, 10 Dec 2026 19:00:30 +0900
From: Junseo Lim <zirajs7@gmail.com>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, Harry Yoo <harry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/slub: cap the number of sheaves in each barn
Message-ID: <axpzbZbUEWCRCXq1@srsys-zirajs>
References: <20261208140254.6380-1-zirajs7@gmail.com>
 <axggXZKGbHx-nUXi@thinkstation>
 <axjpX7iENU4Dx_6K@srsys-zirajs>
 <axoo1mM5wfP4HA31@fedora>
 <d9c6e399-1ab8-47cd-9a43-c7894b1b490c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d9c6e399-1ab8-47cd-9a43-c7894b1b490c@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D8711100013
X-Rspam-User:
X-Stat-Signature: z86m6qez6p9r4f64hfoq7eq7eo5w38ie
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796896836-526952
X-HE-Meta: U2FsdGVkX1/RYVT3E8UU9y9+WCJPmw+BeLqkai1Vz65KMDXapnY/UB6ebIk0XUx0dvNEQZG2V7k/N8r3Q+7LyoIP3VJ6tSDm3ek8cpwwlNubQw/Af9qUJyb0sA0UbdiFthuFXXg71+HHiwvVEv1wIKg6BETX66wAAidJTYesjdvg6m2db7q27KQbHrJOh5NO0OW7RAqEzvh64JNofhu1VxSZ/+MskUi8IH49PuGnMohoqEbRCYWqbcMQ3LitQryFthrRZ1ZE+/c0giZgckv0SR6TrFZvM5o+gfwCht1JbYps/8zsDs+mFcd9ZnCYlGHtz4GrGZtQ9QcP0oqVPHDF8svdj2mxUnehSHWJob1oFuuJ4Zvh7cW4YeYvz5iN+cZzLnNSxiQv4wjWrBxJV+oneCBNLLvqnXPOQ2MIZC5bSpWu1ep8DDlLR7OM0qp7BETQzLtu620/n/d/Tpxyb9qE2wN5fgFxsjIStUW2VhsSRtjYBL+AqYn6gtoALD26PKtRtCl5MpMWN8OxLLo42v4CFutQtIhryv00RZT+Xn5CIy7VuLu7Ng+sKVKYST5vTIiRKgnD73NisYIQpfEK8ihtp5fR1NmcIC6qV40gD9jEFmMG70Hathqdwrpi10VzmhHb+iSByQB65DJBomrTPl6gIOSYul+MLD3JNGMlug2A6xGezpNrOJWb7gVVNLAw3gB96mH707eZUwQSFkaFPu30puX8t8MhvBk/MUKc27VTTTf5rlki0IkHfNUahx+QJS2/vZyuok5Cm3EpQJdp6Rj+QjDaxpHWMVz383KImzlbM/0Mw4C+vgdfpEqTjpXhH+ogFiGC+ZytB8SRK9hYNJTFg2En3WUXIrKwSearMDZT3a2c+qNv6awHE5rT8RXcvzY7B6LrFNUf7QuqniCaIwM8+R1fgsaLhiWf4TvH+Trmx0xGS40nPdNvJewCbGqjzhWFpbaOz00MrwScXZAgJ2B
 MNfJQnb6
 8/avykxzYypLLtC4JuLiJ4/s8UHlApb5eF+eX9Zqsw3iQsFkIrBqYg0ZrMz+VOToXbmqinje6UI8wYHnNyzEJakwPS8HbIAktecGDZpZC7Md8VbmqmjM1E3vgPKvm8xnofihDbJoM4dwAEik08Wgeb59ntzu3kHgmruuGzPJ0EGyFxOc8HHweebewUdY03Ai0sKSOPK6kw3MvTIjvKmuGigqD38+Y7x2aZRGexui53DaMP5nQLpL8YMuensQT09txBRSYtHaBZ4iurfl0RmiZNAANNqc1eauOVuhb9PfzSjIdSzgKiGEOkMojf3MibJ7Cf9CY95MYB+MH92er9V1pjr61XUt3tPw390LAn1vb9FNEcBLqz42OteuZBeQag9lGeQPoDh+fqXYR/Aide+LxPCai/OogFBXm02o3VWRKZrAGU3DMyGNWiJVDu48z4vwN6Cr+QEeNZ63L9Ag/IFeY1ftZ6UXsDkkYv3rEcFfBjrMqPP9ccttS1Vv7B3xcmev6p+B3MPD3TOh6i/1oBqABAQHydH/iceYDOiBUT7m4YayulfiOd/t/W8OOziIS/1kgfgiSW0y8QW9zFK/IRjFI0c2kd6MgY8HGA7kQbx3eOhHwLezObv0nlJ0wb99nFZBYleOpfljqrW4U6gv7tc7WO3VSzGuj3mZGW3X2F9Wb7QJkZKI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 10:03:11AM +0100, Vlastimil Babka (SUSE) wrote:
> On 12/10/26 05:36, Hao Li wrote:
> > On Wed, Dec 09, 2026 at 02:40:18PM +0900, Junseo Lim wrote:
> >> On Tue, Dec 08, 2026 at 04:00:16PM +0000, Harry Yoo wrote:
> > 
> > [...]
> >> 
> >> > IMHO it's enough for barn_put_full/empty_sheaf() to handle this by
> >> > racily reading nr_empty/nr_full to solve the problem (just like what
> >> > rcu_free_sheaf() does now) or am I missing something?
> >> > 
> >> 
> >> The problem is that the task can be preempted/migrated after the check,
> >> and other CPUs can pass the same check concurrently.
> > 
> > Maybe we could add a MAX_FULL_SHEAVES check inside the critical section of
> > barn_put_full_sheaf to keep the full sheaves within the limit. That seems like
> > a simple way to limit the full sheaves.
> 
> I'd try some approach where we allow full/empty sheaves go over its limit
> due to a rare race, but check and enforce if they are over twice that limit,
> so that we prevent the adversary workloads, but not pessimize everything
> unnecessarily in advance.

I agree with retaining the existing limits as the normal thresholds
while enforcing a higher ceiling. From what I’ve tested, an adversarial
userspace workload can control the timing of competing tasks precisely
enough to trigger this race repeatedly. A hard cap therefore seems the
most concrete way to prevent the barn from growing beyond the intended
ceiling. In v1, I capped the total, including the partial sheaf, at 20.
Would you prefer separate hard ceilings of 20 for nr_full and nr_empty
instead?

 
> > (There is still a corner case though. For example, if the barn happens to be
> > empty, one CPU might end up adding a full sheaf via
> > __pcs_replace_empty_main->barn_put_full_sheaf due to contention, and another
> > CPU could immediately replace the full sheaf with a empty sheaf via
> > barn_replace_empty_sheaf. That would increase the empty sheaf count by one and
> > leave the full list empty again. If a lot of these sequences happen in
> > parallel, the empty sheaves could go over the limit with no hard upper bound,
> > even though the number of full sheaves stays within the limit.)
> > 
> > I feel like empty sheaves have very little memory overhead, so maybe letting
> > them go over the limit would be more flexible?
> 
> Maybe we could wait if somebody manages to reproduce this scenario.

I tested a variant with the following full-side checks:

(I added the check in barn_replace_full_sheaf() too, since it can add a
full sheaf and its earlier check may be stale by the time it takes the
lock.)

-static void barn_put_full_sheaf(struct node_barn *barn, struct slab_sheaf *sheaf)
+static bool barn_put_full_sheaf(struct node_barn *barn, struct slab_sheaf *sheaf)
 {
        unsigned long flags;
 
        spin_lock_irqsave(&barn->lock, flags);
+       if (barn->nr_full >= MAX_FULL_SHEAVES) {
+               spin_unlock_irqrestore(&barn->lock, flags);
+               return false;
+       }
 
        list_add(&sheaf->barn_list, &barn->sheaves_full);
        barn->nr_full++;
 
        spin_unlock_irqrestore(&barn->lock, flags);
+       return true;
 }

@@ -3309,7 +3314,9 @@ barn_replace_full_sheaf(struct node_barn *barn, struct slab_sheaf *full,
        else if (!spin_trylock_irqsave(&barn->lock, flags))
                return ERR_PTR(-EBUSY);
 
-       if (likely(barn->nr_empty)) {
+       if (barn->nr_full >= MAX_FULL_SHEAVES) {
+               empty = ERR_PTR(-E2BIG);
+       } else if (likely(barn->nr_empty)) {

The same adversarial workload still brought the barn total to 40–50
sheaves (maximum 68). That was lower than before (for some cache
combinations, the overshoot fell to just six sheaves), but still allowed
excessive allocation. barn_put_empty_sheaf() was unchanged in this test.

If we rely on a racy read on either side (putting full or empty), the
same workload may still cause the barn to exceed the higher ceiling. I
believe the patch should ensure that this ceiling cannot be exceeded.


