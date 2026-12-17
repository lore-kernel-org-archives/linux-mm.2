Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 008A9606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8+XDtK/
Received: by kanga.kvack.org (Postfix)
	id 1E4B86B062E; Thu, 17 Dec 2026 15:57:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1BB246B062F; Thu, 17 Dec 2026 15:57:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D1066B0630; Thu, 17 Dec 2026 15:57:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9297A6B062E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:57:20 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2464EC04A3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:57:20 +0000 (UTC)
X-FDA: 85554685440.27.E6F8394
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 7E5441C0013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:57:18 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="f8+XDtK/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of "SRS0=xPBP=KE=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.105.4.254 as permitted sender) smtp.mailfrom="SRS0=xPBP=KE=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541038;
	b=PH/UAcKMFW8tvrr3gwEPv5uCYzeLuSefu/h4W0zMVd1doxF+rn+ljIq6RFtUQTmg7Kw7P1
	mOU4/F1BjXsgMDtp4rb6btkcYo5WmZas1LZkAF2SFHgmYkXHgvDHAAc4Gcy2SPP9wgoVZB
	pj6ieNeISv7atL46n3cMMsaT6IT6gLw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541038;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5RtTKBfQvAqvNu4cblztoLrfgE4fzaF47Y3mXjgpt7g=;
	b=Xz5mlkU2EtHK6DDO370OrquqA9AlMsC006yfZv48v7uZkyxHbskaISr+NR/xN3AYdgI29d
	OZL7Y096i29rJ34eLdxPz7QFknKtH6LlazOPv5zaHahtMg7Vecu6ixiyCZHQznEfXZqm4O
	mFNjOyGxvWh9Tg2ufxTYjWbrQ2n9pLg=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="f8+XDtK/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of "SRS0=xPBP=KE=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.105.4.254 as permitted sender) smtp.mailfrom="SRS0=xPBP=KE=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org"
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 18CF860E9E;
	Thu, 17 Dec 2026 20:57:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F481F000D9;
	Thu, 17 Dec 2026 20:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541037;
	bh=5RtTKBfQvAqvNu4cblztoLrfgE4fzaF47Y3mXjgpt7g=;
	h=Date:From:To:Subject:Reply-To:References:In-Reply-To;
	b=f8+XDtK//jxGHe+t0AJJuQ44S4Z7le0ksB6ggYY8pnwY7KLpvrJdee9P1BCwf11us
	 OmGUzD6I5xgyYLK2Bch7jiJSc8aY/wSUCAK8EL+hr+R4uQAAFEXhpB0Ecst8+VkF/G
	 ABoYmxqfdE3PJy02kHeTk1Gv+YFm5mRICHnKbAuyv6oRXSOALa5ayS96j3+pJFt6aD
	 Lg+UVdBWslW/uLvnleHRxlQcjMKjhQ9GqtA4gfEHYL9N8migC6IFPEI3QECnj0Yuld
	 CbczLuJJi4VTTpkxYD43HZfsuj5sQxaVoqIKgiT9qjmW32IONJQHqDcQyAc60Mkehs
	 sE9K41tAnvYfw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 7C1B3CE0421; Thu, 17 Dec 2026 12:57:17 -0800 (PST)
Date: Thu, 17 Dec 2026 12:57:17 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Michal Hocko <mhocko@suse.com>, sashiko-reviews@lists.linux.dev,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v3] mm, oom: move MMF_OOM_SKIP after page table releasing
 in exit_mmap
Message-ID: <55eab37d-90ec-4924-a72b-e7435b2424e7@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202212147.379270-1-mhocko@kernel.org>
 <20261204090827.568530-1-mhocko@kernel.org>
 <sashiko-outbox-251335@kernel.org>
 <axbF1lkAO8Fo8bq-@tiehlicka>
 <4dcd0d1a-808b-4822-8fab-411fcbae8d67@paulmck-laptop>
 <axqbXhKs7_IlQuqb@tiehlicka>
 <dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop>
 <1f639f5e-802e-41ae-b07e-cff29a499a0c@paulmck-laptop>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1f639f5e-802e-41ae-b07e-cff29a499a0c@paulmck-laptop>
X-Stat-Signature: oj9cooedwmosurt8pkgxcgq691kkityp
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7E5441C0013
X-Rspamd-Server: rspam07
X-HE-Tag: 1797541038-868437
X-HE-Meta: U2FsdGVkX19Ipzerrs8hgu3rKXU+5XfRNqATmKOEwRSd/LH/nH+WfbtFujB5KVRhPnQDXQXUfMSBVQ32K6dpPRJQYwL0aYURhVkQ91AZiFRBaziW2Wsihxi3BrWL4OuOMA7Rjr8DLXhqkV7KtZ3jAWED7mc12mw3QUck/Aa0W5I7FgW86WNgSIBABWKadkgWKF3RHf4h4atO3tyH8Q+Jnf1Q2ARWTVk7yCy40uoOlnVIpzvnEv4kvLJamxJQowHXwUSNuz8/LBqSlGakddg9vYMXCFR0o10qZlanf6amo09zTHFDrmXsUp5yG4/qobaDwaxF5DwNU4VSMNYbaoGAdEpf9tVgVX4eCz6/P6slTfCmTjdJg3HlhKMxy7nD6NlfXwpDc5BrNrW6QIexY2qvK+CMHnITbS5Q7vLAxKPawGiMgH6dUeAQ2Ur66mh4LbPe/x42p3dNdFEPABsjZqyCGJNd33gXg1hlrDkd9JkAV7Bi+thRMTsSEBaT4c6ztELbLlgxAmuGFhYMsom1YqCQTy2jYYtBYgPdcgZiz4kBGBFBgn53TmtI4meSV2HoLmwLKZhco66JzygRz2mj+nbLxpcjgNcw6uZU3NuGFOpTmxSSt+9yWKCUJvw2VuuO/coRxAQozC4DkroUIhXbxiFyYaia7j1AY/hbiI/lYznKKzM0kP2tE2PXgHWe5DH/7ooc8inymgiCx06jInrgb6i/2r7O3erYUkAdGteu+RLSPqQ8UYzC84X3CBCoILsfYwCaEdBwzVACEv0wilHohwEAakzdcRXnnUr5wGviOfOfQ9J7SF/WdRJFcXxNG2K2CMz0RVvBEczhLSM7+kurWWAwBnfx05p4mh0Q/rw8V5alIRqfNLRF4zPpK8j+AZxzIHSE0Xu3g88c55kk4DmArf9sOpa14WhT46mfpNMTbG1Ilav+N1uzpVwjtcopiSih7AYj1K78PaWfsTo+trGLxCB
 bCGTVxrX
 QbbLxKjNKtA4pdyV0gBqHSTf4FmUWoSsvQxVVWeUl0jUyPozVT303nUf2f1wb/ZjTVuXVRIshKuAbj3/R1Iuub+SkjFtjbU19f8AFpU5IiimdbzQTFp6J30FsoGl5ccA6Vsvh+LY5GveHUDoBQL/T3KGtf43V/6di1jD88bbnmJ4R5pLH5ETnk+TfYP4z5iq2LcBNYbqZcyGJveHXvR+Uxv3QlkaQV4I7Csj+psIdWgTtIfl2PupqdSCvLvyofcMneyatJUm1CBZred9IYKTnZXo0vLZvtkxfNdWJu6KKfl6bMWSaYS+n5aY5jnXsGHh37hCJXeCv1Zp9tbcUB5LwlvuDek8k10RRVSkVU0jYcOXNJLfx6wQhPdJKvIkC+jfiBcrg7VKgUFneOOgZW0p6Q9sKLe+hnQFIupav9XMCdExmWtxCsu5flSNm0ZehN4r4PPiXSa9XSQxf2DNUdytbPM2/Pz+tcqPs7/6lwJLCL5jNBDCwrbhUIBfS+yk9fgqPJbnAJb2T2GnBaKi30O1kShGksQmPsaq+ZoQ0P1KMCdAYC3u0yRua0XYMJNSlcBLPmtBZUpi3fmbFM7aS/scIphcLGZ8a9uqLNB3sHJ607G+QgqiN9wabV5igwHqbbZrckTFQNcdJBQFwDAWjFM8zUsAJUlLixnDGIDSWG2rdJwhRXxfQNT7AoQuoh98KHEFUvU8dm5xgkgLAs+Pbkfr+OQKkPHtmsGldHT6L/ItsW+BmTjH0O/i7Vhn5u+5btgAGG5nVD/lze+tb8aREydDVTisiWA9llKQlPkp3zMc4i0BTXha42jtRy8he5udkBSOlxm8epeuQZMebWrN7uWRQMdSs0JQA3331+R0sJXYiOkliPaEgLrIpBOm9y0UqZ41PQuhRl2hswUgAQec1iBLaFYy+gMaANE4kQGeRwcZnsYcLMQolMtyxBidD8Fw2685ygW08
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:53:17AM -0800, Paul E. McKenney wrote:
> On Thu, Dec 10, 2026 at 09:34:46AM -0800, Paul E. McKenney wrote:
> > On Thu, Dec 10, 2026 at 01:30:22PM +0100, Michal Hocko wrote:
> > > On Mon 07-12-26 09:38:48, Paul E. McKenney wrote:
> > > > On Mon, Dec 07, 2026 at 03:42:30PM +0100, Michal Hocko wrote:
> > > > > Let me add Paul, see the question at the end please. I am leaving the
> > > > > full report for more context.

[ . . . ]

> > > So is plain rcu_barrier acceptable considering that in a group kill
> > > situation it might hit many tasks at the same time?
> > 
> > It should be fine.
> > 
> > And if we do hit scalability problems, we can apply the same techniques
> > that we currently use for synchronize_rcu() scalability.
> 
> For example, if you do run into rcu_barrier() scalability trouble, the
> commit below might help.  My testing indicates that rcu_barrier() is
> most at risk on large systems having absolutely no RCU callbacks queued.
> In other cases, the increased rcu_barrier() latency reduces contention.
> 
> Of course, your mileage may vary.  And if it varies in the wrong
> direction, you know where to find me.

And rcutorture showed me the error of my ways in the positioning
of the change to "div" vs. the testing of that same variable.
Please see below for a more heavily tested version.

							Thanx, Paul

------------------------------------------------------------------------

commit 72fc8bf686e963823b251d513dae783fb5c2080c
Author: Paul E. McKenney <paulmck@kernel.org>
Date:   Fri Dec 11 15:36:16 2026 -0800

    rcu: Add limited exponential backoff to rcu_barrier() mutex acquisition
    
    Running an rcu_barrier() throughput test on more than a couple hundred
    threads on a 300-CPU x86 system results in excessive delays due to
    contention on rcu_state.barrier_mutex.  This commit therefore applies
    limited exponential backoff to this mutex acquisition, but also checking
    to see if someone else did the needed underlying rcu_barrier() operation.
    If the backoff would exceed a full second, fall back to unconditional
    acquisition.
    
    If limited exponential backoff proves insufficient, another instance of
    funnel locking can be put into service.
    
    Signed-off-by: Paul E. McKenney <paulmck@kernel.org>

diff --git a/include/trace/events/rcu.h b/include/trace/events/rcu.h
index 991fd6f41e4b0..747dc4ca39fcd 100644
--- a/include/trace/events/rcu.h
+++ b/include/trace/events/rcu.h
@@ -788,6 +788,7 @@ TRACE_EVENT_RCU(rcu_torture_read,
  *	"Begin": rcu_barrier() started.
  *	"CB": An rcu_barrier_callback() invoked a callback, not the last.
  *	"EarlyExit": rcu_barrier() piggybacked, thus early exit.
+ *	"EarlyExitNoMutex": rcu_barrier() piggybacked without acquiring mutex.
  *	"Inc1": rcu_barrier() piggyback check counter incremented.
  *	"Inc2": rcu_barrier() piggyback check counter incremented.
  *	"IRQ": An rcu_barrier_callback() callback posted on remote CPU.
diff --git a/kernel/rcu/tree.c b/kernel/rcu/tree.c
index b55907f4bac12..3d557ac2f560e 100644
--- a/kernel/rcu/tree.c
+++ b/kernel/rcu/tree.c
@@ -4028,6 +4028,7 @@ static void rcu_barrier_handler(void *cpu_in)
 void rcu_barrier(void)
 {
 	uintptr_t cpu;
+	int div = HZ;
 	unsigned long flags;
 	unsigned long gseq;
 	struct rcu_data *rdp;
@@ -4039,8 +4040,24 @@ void rcu_barrier(void)
 	s = rcu_seq_snap(&rcu_state.barrier_sequence);
 	rcu_barrier_trace(TPS("Begin"), -1, s);
 
-	/* Take mutex to serialize concurrent rcu_barrier() requests. */
-	mutex_lock(&rcu_state.barrier_mutex);
+	// Take mutex to serialize concurrent rcu_barrier() requests.
+	// Use exponential backoff for high contention.  If this proves
+	// insufficient, there is always funnel locking.
+	for (;;) {
+		if (mutex_trylock(&rcu_state.barrier_mutex))
+			break;
+		schedule_timeout_uninterruptible(HZ / div);
+		if (rcu_seq_done(&rcu_state.barrier_sequence, s)) {
+			rcu_barrier_trace(TPS("EarlyExitNoMutex"), -1, rcu_state.barrier_sequence);
+			smp_mb(); /* caller's subsequent code after above check. */
+			return;
+		}
+		div = div / 2;
+		if (div <= 0) {
+			mutex_lock(&rcu_state.barrier_mutex);
+			break;
+		}
+	}
 
 	/* Did someone else do our work for us? */
 	if (rcu_seq_done(&rcu_state.barrier_sequence, s)) {

