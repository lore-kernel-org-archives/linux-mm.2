Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0DDA606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 15:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=guQ41h4/
Received: by kanga.kvack.org (Postfix)
	id 9FE7A6B05B2; Sat, 12 Dec 2026 10:08:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9AF106B05B3; Sat, 12 Dec 2026 10:08:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C5386B05B4; Sat, 12 Dec 2026 10:08:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 624BB6B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:08:34 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 526AC1A0C68
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 15:08:33 +0000 (UTC)
X-FDA: 85535662506.19.CB67E45
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	by imf30.hostedemail.com (Postfix) with ESMTP id 0397280011
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 15:08:30 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="guQ41h4/";
	spf=pass (imf30.hostedemail.com: domain of malhyuk97@gmail.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=malhyuk97@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797088111;
	b=iCyEEl5arSO6e9DI3HlJgDsj/v/cThHq3pPGQjc0sfQe0nzXjWUjg5wWs6/L/QkFnuoUUq
	ECBL5LvW9mDNRdVLneDNcGClEHEc8slwfEmYrpGGhDJlrG+1BlFA93q0OyhP0k7T6HRwL0
	tEyG/gz6Kc7FYwuANYlyFUi2BdtzdtQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797088111;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Skd//+CPRUn34aYcqTLAeScnxt7MBuDoUCUqXJhqVo4=;
	b=ov8ybzS/Cygp4LkR0ZOZUSuod9GkXNuDyx3LXdSnbctiw273OSH7rLmG99jwTaYtwiv2Es
	g9iv3jUKd7CWv/vD64pvL1uCcEsUVySBtZj3vf9Y6kiQk2dijVhWwEWPhpLrPoP0GceLwX
	Rx8q3wVqOP+AfxlbAX2nMMNZlxwOe+8=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="guQ41h4/";
	spf=pass (imf30.hostedemail.com: domain of malhyuk97@gmail.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=malhyuk97@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386c336eab8so1642963eec.0
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088110; x=1797692910; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Skd//+CPRUn34aYcqTLAeScnxt7MBuDoUCUqXJhqVo4=;
        b=guQ41h4/OM9z122jsG2MuYMU0kVpGpaXxvrYLhXpsoOn87HQmkTs7/97tXJlEAZLP4
         EpwF2znwWet83dEhZB2bAdWciutAaBF3LUTZg8PUzTUFDgTokKkCgc5FGkMcsV+63uyp
         rB43USRM6U/WaCNGCDOgOy/r8b25b0vLSQ8KaKx0thEC2t+fvYW+GlH4klwn+oGxQSGk
         oClPaQeUcltAdBotYLTunWRY6IubcSarcTuk98T9/anK89AypK1ciAs8G2cggjXsnJh8
         nE9KiMsFSr7E0bdfAfOzXKVbAWiSxYr4v9yNv6PKauoQV1y7kJy5dlaenJm1M+MFgZyG
         mESA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088110; x=1797692910;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Skd//+CPRUn34aYcqTLAeScnxt7MBuDoUCUqXJhqVo4=;
        b=iefjrNfeUIuC9fIf1oa+VcjKTm77X5Loz/U7+aBKItozfpvfywOK5zteklW4wOHtOC
         sEklHScUNhrSFZSxkHsBatyxATRo6d7JHzkiyTBptBMFczdm4pmo2rsF+s9VKMInVEIB
         Wo4frNetm0jH4u4ka02R0+vjYEzjTgpcFGYf80wiTkMKdnKSzfiUsCppVUnZkLj60EVl
         7QxctUfkzlTV6QHvn3x++buqQRbbbzMc/70kVk5zq1O2vRVQ5hEBvNGtdTp6X0XhXwKB
         Tb3ZrhT4lUmTh3bWyEugoGq1tmawth5ceWeuYMtaNZDytrDP0ONPcyO4ai5TqN2i06tu
         33EQ==
X-Forwarded-Encrypted: i=1; AL+hErFZm+l5WrzDeagFkgmxyZXyIYzxVbQBg2XZ8cDtbZ3QflqC1TpMnWt0NWx5wkUGxktGj9Rr+4gU0Q==@kvack.org
X-Gm-Message-State: AB4q+uGWPaglyIZnEJDuAY4hA9cqPWjaLjtfqvuyPrnVyWVngKdpQeta
	fSILPIQDWIAvhu+jLVAu8+RlwjCp2r6CwMn1D5EQupTAKYEUR9GbiIY=
X-Gm-Gg: AZFdTZdkglCJPDNfLU/gfZxv+hGuFCpZCrHzcgbm13f3ESGVZ8vzGAmNjJsdEZt5uWf
	mNoLVmXez/P3oZIHTB0vkgp1hp71de5sMaAY5MYd4eY94Vwjl0mUWrl5Sc8fEbYgZKfnIgPSyyk
	8ulbIDF6BiVjOWKXa18cFwy5n6NGoLrt2XXAMKzGdah2j0ODyhVEsv8cwpWwAEqV+g3CoTKyS0I
	M5lnq8zD+jBcVSm3XXjuue6SIJWssbLoHXibo7P/bzbUU5f292jS3fV96cRWdOCtrSOKAgPrIHF
	ZGl3eaSZxCS05OYnldGr1NDhZvajYq6vUnu3qquhRG0lXlHXKrDI86FVhBNuS1X1UceuFDtnf0V
	VgfZ8iJV2KTRJfD+W0wiivJ/BySS9GbNYqxuUNOkjD80BALNdi0/k6UoT0nbUD0xE33lZJu5NCn
	fNJnHb5c6tgZtUuUOAyluG/tcGCG1Xyd0Kvq03vVSgDKbYF5uU8DNZ7TmYxuSOPuApDW/LiYv9T
	xMeQDkKOEHqOvywRULbg0IfHc2eu5dHTS9Xemb3w9RKV3Q8K1URyY3Rs4MvdnMWn9Q3iFnYyIIg
	HRYEjWNrGb5lzJ193aWaDf4+/6jpJcIMFnkcTUAK5GKJWwGdCBDa131wrIDrJ8CPemU=
X-Received: by 2002:a05:7300:b091:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-389f454d61fmr2005159eec.0.1797088109340;
        Sat, 12 Dec 2026 07:08:29 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068077sm7654105c88.2.2026.12.12.07.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:08:28 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: "Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: maple_tree: mas_prev_setup()/mas_find_rev_setup() can return a node pointer as the entry
Date: Sun, 13 Dec 2026 00:08:25 +0900
Message-ID: <20261212150825.178168-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 0397280011
X-Stat-Signature: yszg3g4zsmb9refku1uc83icmrptfn6t
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797088110-334858
X-HE-Meta: U2FsdGVkX1/HCcggB39Ml/6zlOtiWlm4fon49OoFh8abzOX2gMi/ZAm5Co1/AkzgjoUo0lWmwqzrvIQAXURtzgx2jMdIcR9GatBdC4WBJ9Vl6qx6QlU3w/jdUVQE9Fs4peHrxFTJW/DowolU+oZSvqQJXONAiRyEjvwVJ9JUxlHiU7LvjyN2W0bfHFHzKgUL51TpNmL12lsNuYJ4x6GvnzLrfguorJw9OQWW/oNtIvrp5TjkuUk96b5LV7uS1apefgsL1aBlwi5gRe80XwYX/6dWZ0jv8fRkJJOEuNdrzwTifKaYVrDM2vCN/IF+FkVsBpyypSA6/yOnORlogrM9jDGi//nWOTiu35RKBvZf3MXVJrIuaqLtKCfYVoIoLoZTy2ea7u1Z0D017MLw3B0GaFv59xmqneCD5/MvInFdnJ0dLaupryo8VOcHPPMQNbspLDWrUmQVyWSkSbMrqAwqwXiys82QnCmjaEnDcMSPDIVc9W5MvcVKs3NIQEpoz+gITEhcZCah97sQhrX4mEfjoTLD/tv+e+X+xYXRsbmXxzfFdEW/m4yvHzDYdk1Jh/FmZDyminKHwa7xnbMHhzAvnsGOl8in+cyhXkh2mZmii3XAIlfuVfQb98xY12AptchXO9sXLZ4DRl8W/y7vgcxjbm7vEmx2egliHCN4Cdjw1SV13N+RiqayvhaMlaWVva1r3n9Of7m5H5Af4JgCoIcNf+NN+E6hQkZPpSJDrGn26ONICBL6VU8uq4WDj9XOM27ZO2bhmTTWCBwnmtFw9ufl9quZrIHYcWxGvHquKKIlIM3Rbz+itDF2QlWkaABCMaWSMeCWGPuhum5J4Zlthyyat5/p4x+XI3gbsieN6P4qkVTNuwDDCfxTXT/dzhmBzoHObGys9mvTWN/clVaVRN3GkYdc13lGp2ch7WSCtFMYO98Oc7ECIU0gmFqZZn6hcbUCuVudZ/uipYxFfGtX7/n
 ketIOsXG
 FJ0P8TcSezlfFuGCsmBDXrq3aIoJ0TUIbz+14MENIYrd6x/TrRRzki3Xe1pe4NxbqqjxLM1RaHwkINHjhfLH4nXECEMy4Qq+Z/6kLm89IHZjXEiX/WBHQI0fYcSb0N1NtG3YtSyGdo5OpXKveQ//pzUqatYWmeDxm5P5M9+qfN9saNWDB1Hyd2qibbJ0hJAbn12/AoH9SbM/g+8VnTUupEAKjYocFfHTDq+9Lf/S5s1w5Rx6F2kQ/rScYFy+7XleFlQbSbu3Wy06+/lbTwiGt+adA+amQYI7in34G9WjMv2Ys6hOYlfzBHthtTWPTwo6H5yqGcZF7WMGHfwNmOB3ZdLOtL0LVuiRxau8lcO4d0rqQN+ShRwAuEupuYniIAgezxnpWEEv/c+opBCQix8PNeq+UNTCDUFYyEZPBiZ8ydQoY2pwVRye/81IrtSn4Bw4CJjJZgJWn+s4DkYOhJFJE8IAKyrhoHItlBOihPJeB+hhzi1MCjNp4AIdtJ+9f2kt6CJnjaXnv/sms3acidzMEfBWbkEBF3Rgw14Oa/pvmaL47LZlxl6viEfB74RjJzx++04IWBgR3V4ps4oNE8fxsTI/JMG5JoWIzdNAUNbhyahnCtfVK2IeXxNJELCECd37MewjFScFGW3J59aiVoecZH0Qh/nH/vgu7I6gOGvVLIdfDzyk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Liam,

While looking at the reverse-iterator side of e8a71f284ba7 ("maple_tree:
fix rcu reader NULL dereference after the tree is emptied"), I think the
setup functions have a related issue that the series did not touch.

In mas_prev_setup() and mas_find_rev_setup() the walk is done once and
then the root is read a second time to produce the entry:

  lib/maple_tree.c (current master):

  mas_prev_setup():
    5288	if (mas_is_start(mas))
    5289		mas_walk(mas);
    5290
    5291	if (unlikely(mas_is_ptr(mas))) {
    ...
    5296		mas->index = mas->last = 0;
    5297		*entry = mas_root(mas);        /* reread */
    5298		return true;
    5299	}
    5301	if (mas_is_none(mas)) {
    5302		if (mas->index) {
    5304			mas->index = mas->last = 0;
    5305			mas->status = ma_root;
    5306			*entry = mas_root(mas);        /* reread */
    5307			return true;
    ...

  mas_find_rev_setup():
    5613	if (unlikely(mas_is_none(mas))) {
    5618		mas->last = mas->index = 0;
    5619		mas->status = ma_root;
    5620		*entry = mas_root(mas);        /* reread */
    5621		return true;

mas_root() is rcu_dereference of tree->ma_root, and it is read again here
after mas_walk() already decided the state from an earlier read of the
same root.  For a lockless reader, a writer can grow the tree from a
single-value root (0 -> value in the root pointer) into a node-rooted
tree in that window.  The second read then returns an encoded maple node
pointer (xa_is_node()), and it is handed back to the caller as the entry.

This is the same shape e8a71f284ba7 addressed on the mas_prev_slot() dead
path: mas_prev_no_node() is documented to return "a node if the root
changed again since the walk; the caller restarts."  The setup paths above
do not have that check.

Reachability: I could not find an in-tree lockless reverse walker that
reaches these paths concurrently with a root-growing writer.  The only
RCU-only reverse caller is offset_dir_lookup() (fs/libfs.c), whose writers
hold the directory i_rwsem exclusively while readers hold it shared, so
the tree does not change under the walk; and the VMA trees never sit in
the [0,0] single-pointer-root state (a VMA always spans at least a page),
so lock_vma_under_rcu()/the /proc/<pid>/maps readers never take these
branches.  So this looks latent rather than reachable today, but it is the
unfixed counterpart of a bug you just fixed in the forward direction.

Reproducer (userspace model only, no kernel calls): a small harness that
injects a writer between mas_walk() and the mas_root() reread returns an
xa_is_node() pointer as the entry on current master and on 6.12.y, 3 of 4
positions:

  find_rev empty->node     ret=0x...1e xa_is_node(ret)=1 status=2 index=0 last=0
  find_rev ptr-root->node  ret=0x...1e xa_is_node(ret)=1
  prev ptr-root->node      ret=0x...1e xa_is_node(ret)=1

Proposed direction (your call on the exact form): guard each reread so a
node restarts the walk, mirroring mas_prev_no_node(), e.g.

    *entry = mas_root(mas);
    if (unlikely(xa_is_node(*entry))) {
        mas_reset(mas);
        /* re-walk: the root grew under us */
        ...
    }

or reuse the value mas_walk() already returned instead of reading the root
a second time.

Found by auditing the reverse-direction sibling of e8a71f284ba7.

Thanks,
JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>

